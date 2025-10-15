public class OlderAccountsUtility {
    
    public static void updateOlderAccounts(){
    // 作成日の古い順に最初の5件を配列で取得
	Account[] oldAccounts = [SELECT Id,Description FROM Account ORDER BY CreatedDate ASC LIMIT 5];    
    // 取り出したレコードが特に古い５件であることを示す
    for(Account acct : oldAccounts){
        acct.Description = 'Heritage Account';
    }
    update oldAccounts;
    }
}