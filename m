Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A94606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 07:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RbM1PgFz;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XVPgdtL3;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=wNud/1Ls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=; b=RbM1PgFzTnOrOD4zvdJqijay3w
	Hx3b+wwanATrtPO7OZXzhY5ViHAtJaaEmSPHGxTPRYItIuwv3fHJl0KL2/jO/8CaeM09d+g/S8Ykm
	ufXy4+Z0RsTgsEdfwSt72GUiyaUM1URTbxQMdHsvA6RBLNvRhTsWApOJfkmg+zmKdNL6Yt6tuJ52a
	Nv6LhgIHaKUY/G/XpWXxpUTxLw+yrwlJHJBh/Dgul98KYLm5Q3xVR7xr4g6MQ574kInU/H5DADN+n
	2wvX0ZlGgnHeXqpjH36Z3g7kYYGF0oPtg839eXhbS8sgDRxJBYFMnQ1KvSeymJnrwaeiP9piGM93i
	Sa2hq/JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq3V-00000008RDP-0Ou5;
	Tue, 08 Dec 2026 07:56:09 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq3S-00000008RCM-1hVW
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 07:56:07 +0000
X-UUID: cd1d36eef2dc11f1a36277631523a8d6-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
	b=XVPgdtL3te+OIl6oyN6EONBOhmmhXvYH6VaHqRyF94xGpocGyd80bwloaOhWV0vXNG1Gj8H5DaznKhlXHkqZnYBQv/anio/dkhb6s2Z5/ajR9kN8RQ2SRViwa2BzPW1W9dF3wCQLwZbR4N1Ive11Jnoxed/lZ6ae4dAvJcT35og=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1d120724-d7f0-4a51-a5ad-8237b1401d09,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b0b25467-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cd1d36eef2dc11f1a36277631523a8d6-20261208
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 155649170; Tue, 08 Dec 2026 00:55:57 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:55:54 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 15:55:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kKNYHx9UC/g+E2A0j1zJGIUVuBPBjz7qfJ4lYePdLhev370+C0r6G2Fdaykntc7TZKU1AnUF3+HpIu5m1NtAt37TWaLvOwpdsR2tn9aD+eaP8poGN3Q6NhfWrDa76HowRj3/RBTomlnyTgq+TloSpUbebO68KbcLjhttc+AyT44qt0U4zf6xcW0aGKRlHhS6C6UzizfLC+ng6C6yBaKDlvyWJ6v6fsH27JkTIvWbWlBdmtseFrVmqlyE5AOWXOv/evA163/ZdpxzFMgaYmN8E45ngFX1skFt4WBC90XguFlEt3ywCc2dLAPwc450mNIklPyDAKpfU0IOK4uYoSYacg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
 b=rmJvwvfTz8wJOeej8tn4KhAX0RkTJKjppXK1ruWwmAxWhGUNS81JSQd2CNfkixAus/f9WLXrxOYWJOtl1PGwJ+S+Hc+a5XqU4pIT6uVn+fw9ZUs64hRxP0osJ+IFie2yl1eWgcdsLFYeCDfSr1Va+mg4CT5SckRb0/8y1OuGbe0LalHj+Wy6rlK4BBRej5RKuoKd9uIhBGAeRUPPIH7XGmMXpTVGMAg2dhJbbt3byzWBS/o4Kb5RaSJ52MFDBhwQLINV+VV3c96ZKuPwAUCC8XdWhYoXqS0QFzQQf7vKdW5dtO+2yPKsJgEz3W6PndXTmeXKZAuh+YPbGWggkg8GAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
 b=wNud/1LszgretCWIDxSaPaRZeCHp2o1F4svBlQ2unSfXZfTSa7ZNdCkZipaRCsXc0qrd7VI04NWrtrR+tqykr7zTw1gY3NOXyCmfQRCRYg8cXsARgr4AwysSDMtHJvftVr5K/kdRZx98PtHTdKqAJSCz7QlyRKHXo9l/nkgiOms=
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com (2603:1096:101:225::8)
 by KUYPR03MB10022.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 07:55:51 +0000
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a]) by SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:55:51 +0000
From: =?utf-8?B?Q2hyaXMgTHUgKOmZuOeomuazkyk=?= <Chris.Lu@mediatek.com>
To: "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>
CC: =?utf-8?B?SGFvIFFpbiAo56em5rWpKQ==?= <Hao.Qin@mediatek.com>,
	=?utf-8?B?V2lsbC1DWSBMZWUgKOadjuaUv+epjik=?= <Will-CY.Lee@mediatek.com>,
	"marcel@holtmann.org" <marcel@holtmann.org>,
	=?utf-8?B?U1MgV3UgKOW3q+aGsuasoyk=?= <ss.wu@mediatek.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"johan.hedberg@gmail.com" <johan.hedberg@gmail.com>, Sean Wang
	<Sean.Wang@mediatek.com>, "linux-bluetooth@vger.kernel.org"
	<linux-bluetooth@vger.kernel.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
Thread-Topic: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
Thread-Index: AQHdhe80uGGuiDGt0EaSUsFY3C24r7dSGDiAgACrGIA=
Date: Tue, 8 Dec 2026 07:55:50 +0000
Message-ID: <0fd440923c73d24aeb0127b0eda19c404c750cdd.camel@mediatek.com>
References: <20261207020345.22917-1-chris.lu@mediatek.com>
	 <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
In-Reply-To: <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: SEZPR03MB8664:EE_|KUYPR03MB10022:EE_
x-ms-publictraffictype: Email
client-request-id: aec70b3a-4084-4939-9cb3-b2c8144086fa
request-id: 57f3f75a-4bf1-4189-4ad8-08df5500ad89
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|11063799006|4143699003|22082099003|18002099003|261102123227099003|261028144727099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: 3Ximvp+bc8nVLlfVMRDTFQfNHry7mwjeCow59I3K/sTgFrBF7yiLNxPCDzZ+kLOMf4DLVTIqn1yrZ3qaUzONSANTSM4nQ+0Wocn08EeWzyrR4XWlnlr8ehm6FwLT0jWa3h76dCuirwUM3K8GNoq6ne1UkNOn85KblCqiFXzkfqCxicPh+g2SN4Dv9d8glZk4S5m/a9oA/2r7GRMMjD1WM/iitXoFZdogsp1cjJQyKNQwzmj39IS/dKHFm9eMZo6ddjQ8nPW85Jrr+sUPBJHmPLLuOKqapUywqAcQ91k9HdChIn7nNmmQayqNcBwDE+Lcb1GF9Jv23n+AAapIlb5EqSNXJ/XSoZH93RWuiKS1aL+aRlD9iwvmwKMmpePz0Y+aUw++sr/FiiWtmWWX6RxJ8nO0b139NcNO4/4JPddG1rAGYapWM+If5+Rd/QV8WeAG87Y/ijrJO1rr5AUW9GorRgCR3w4Y1KEtzCH0pnDf5NcwzGTxk30dx3SAm/Tqe5SbxEEbfIf3A+C2bDcDZ+6T/htls0VqHtT4WG2h7ZQQ3nWfFFeakqWfUmzkzDnauTqRTwBGeNOoXXikE4k07KsZRiJizU8RdqQ5Q7Qcfq1b1UnrxzcJxdpAlGxNylXy47fJ3QBSZflw3VeO3WLkM5VFlI+0ZY91Gg1WXhiaVZ7/Xm8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L1JtcFRWMEdPNjgzc1VuVnpJRlJGVVZKRXBqZ1UwRXdNSU00M1FYVGlLaHdP?=
 =?utf-8?B?WmNmSGhQQzU4Q1pmR1BuQ00yYnloSUJKMDlUYnBiL2tqYnVvUi9qMmpDRHZk?=
 =?utf-8?B?NWo1VW1ubko4S3JDbk5ZQTlHdkZ5KzB5eGU3bU02a2pOL08vUTBGVzhjcC90?=
 =?utf-8?B?alFXV2h3dFNMc0VrTHlpUHQrOGhGUUJZcUVRV3kyZWFXajE0SDQwM2UycnEx?=
 =?utf-8?B?aWJiMXRrQmU3MnhIT1QxSDFIdmVBVnIwV1VJbWJVMG12dWJFTXRiYXdUSjNZ?=
 =?utf-8?B?YlVuejR0U2ZUWDVZU3BzcXB5UWZCWlhSMEI1azh1S0F4SXlRR1AvQjViaGFI?=
 =?utf-8?B?ckxhMTBidnh1MmV5Unk0TzBIbVlVQXhyTzR6NG5nUDhSUlNoQU8zd0JXNVhO?=
 =?utf-8?B?L3h6cUV1REtZc3c4QlV0Y3N5aVN1cDBxYlNKZ0JqbjV6bE9qNVhUWEtDaXcv?=
 =?utf-8?B?amx4NjZ4UklxMWRZOGlvWnJGTjJMd3R5NCtxd2tYY01IM1lRdW9nMDdjWENn?=
 =?utf-8?B?M0wyVDVIT003dnQ1aGtHVTd4a1A1K2VLNVVOazgyY2NmVHNXbzRORlpCUWsy?=
 =?utf-8?B?UGRES1MxTW9rbnlabWpPejYwejRkdHFncENtbGZ4b0hUVGtLeENWbGsrOXdt?=
 =?utf-8?B?Z2FiTExrUXY5VlFHaG93WWhUeU1UTkpwNmhMZ1V6NWk4aEtja0lobElqaWNS?=
 =?utf-8?B?bkgvbStPcXM3azBQeENDNHV1angxMjFsL0krZlUxSTk4LzdKUHFBMUFNZ25D?=
 =?utf-8?B?RnFMbmNDenVwRXkwdEgwdUNwN0hhQVRHMzlzQnhwUzVIbktJdVNHd01tV1JJ?=
 =?utf-8?B?dzA2Yk0vQXpvTldGMEJQL043RVJOUEVLYTRqcmhpWWRReWlvaTZPaHNhd1FD?=
 =?utf-8?B?dTJRNU1GdEpHZ2NKaU5VOVdYeE5LcldCUjJyZXBrVldONElzUDE1K0hJWmJI?=
 =?utf-8?B?K2w2RUtrR2dlNU80VnluSy8wN1Brd1d2MWhxOEgvWGd0Q3hxYStqblppQ0tq?=
 =?utf-8?B?NWduTFhBTk5WMnZHcFVWRTZhdDF6ZSs3NXVZS1grT0JITm5DaisxWHNvcjdP?=
 =?utf-8?B?Mk9nOWxwQkhzYVdXS1VDaWJyMk5IanNyMEpsVUR2NllGWmh4ZXFkUVUyZ2Nr?=
 =?utf-8?B?a2g5SzVFMnlZRVFWNjc4Vkw4cUozZDhtQnNrdUpRNUZnRWFteHcyVGdXNUNy?=
 =?utf-8?B?cUJjTW5vZDJORHgvZ1ROd2huR25ETEIxZ3pWdS9NclpPWlVaZHE4QlpidkE4?=
 =?utf-8?B?alVtQk55QTBlYVRhTDRFNkFlM0o4Y3pVNHZEWXhuem5uYlVrenBJbXhWVjJS?=
 =?utf-8?B?TnpjUS9tZWExbVFNdkl4U1VqaHlSSGNkM1ZweGR2cXhTNS9OTnRpOU9yQm8v?=
 =?utf-8?B?RzkvYVlKMkp5aGZ0VW9jUjRQbFcremE3a3hsUC85WTFoUmJSRVFTbGpQTVZy?=
 =?utf-8?B?QXBFVUlZTGhyb2dYY3ZkVHVTa21HOGdPbFJBcHVrakc0cWZSYkY5dk1PMUxp?=
 =?utf-8?B?YnA1d3RsREthR3VBZTJndnlUVlNoVWEwZ0ZrNHR0bnMxQkxDTmlSR05sZUFX?=
 =?utf-8?B?S1Uya3UxNlZxMkl4T2l0d1E3ZUUrVEpzRUgvT1JCSk5uWXd4QytFdUdUemhK?=
 =?utf-8?B?U3poQXRjR3ZRVVRiWm1yUU4xSmRTUDNkZ0dWSjZWbytJYitmTHZnaVhqU0Yx?=
 =?utf-8?B?eFAzc1UyNWF5Kzl0d1RTd1ZJWmdic1JsZ281YUpGdlRVcWxzUm9nYVVxbHRG?=
 =?utf-8?B?ZWQvOWgycUpoczNsaUllTVB2Y1k1SmVmY2xyQklLams2WURQYXh1QkJQbjJ6?=
 =?utf-8?B?cnlSREhLeEdTMVdTc0NsWmxBTE9JUUJxRERSMWRlNFJNNlZWN3EwdHZvTzNT?=
 =?utf-8?B?SDN4c1N1M1hVZE5wSmJ0WmtpWjY4anJscWFNbHFneEJFRHFJZERqRlJUUzYw?=
 =?utf-8?B?aEMwRS95TjBnMW45NWZVZ2UrKzMwZ2dZNVVpdnMzVXFtQnh5SjlwSGdOTWM1?=
 =?utf-8?B?cWpLQ0F4S1JPY2MydWZhRDk2cjhCdzZFcmpHcHV3NWJob2NKS01XWWt6NlFt?=
 =?utf-8?B?aTNIVVlvV25GZDFvSG03UWNBd0xuL3dPQVlGSWdIa21uRm90U2pMb3V6Rjlr?=
 =?utf-8?B?N2NiVHp5cHhKQ0tKOFMrQmtaeVl0MlA3QnRPcExZTk5HZHovaVZxOWJXcWZS?=
 =?utf-8?B?cVB2cFJha1VxUWpqeVp6S1dZaVMzNURDWUZ1WElqeFk0Y0ZiQWlWNlFxS005?=
 =?utf-8?B?QXlJcE02NWZlMzZXTWIvUWF3UTNPMGVrMldKNFVVSmZNVjhXb0pzSGR5djBs?=
 =?utf-8?B?ZWxobllFWkxxQ05OZmhBMUVBQlByK1VsUEVZNFAzbjFvOXpVeVBxUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EF09E2180C06D54DA310A422544BB56F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WupQqXTXFzePD3Zxs2kFZze0l5a82sOm88ESpR6Q65qtWL/z7SeuAq7zefULFARR36Vfk7+EOr3pdwYlSEmwpL0X+q+kcx1XjaiEcxzwS06bCFsxNlh3evfX94BOhTNaVOQeL9UETJT4bZaWxWidMXEqZtqORQTR0vB27eqIN6cLX4fLt4hjZ5clgouwjSaEozCOlkBYNKRlk9oo/gR4U9BIwoQhEZZO0NEdDQk4qK6uF9CQjh+0gwgYXXteciwZedr9URMhHvyug4mbIwnFra0SrpQCoYb53tUQBMt0huhGnjFyy4J9D/fE1nuIcSFB/24BOe3fMzSs8n+zDLQH3A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR03MB8664.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57f3f75a-4bf1-4189-4ad8-08df5500ad89
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:55:50.8661
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ae8VZoDiUb2eUUTWg2P6Xb+TTPdQRNvqizfSfo0Hg/4Yfnn5AyatmfufQ3g49Pm6bZ44KrBGL5jnoioXK9LCRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_235606_643803_B3607E24 
X-CRM114-Status: GOOD (  19.65  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTHVpeiwNCg0KT24gTW9uLCAyMDI2LTEyLTA3IGF0IDE2OjI5IC0wNTAwLCBMdWl6IEF1Z3Vz
dG8gdm9uIERlbnR6IHdyb3RlOg0KPiBIaSBDaHJpcywNCj4gDQo+IE9uIFN1biwgRGVjIDYsIDIw
MjYgYXQgOTowM+KAr1BNIENocmlzIEx1IDxjaHJpcy5sdUBtZWRpYXRlay5jb20+DQo+IHdyb3Rl
Og0KPiA+IA0KPiA+IEFkZCB0aGUgVVNCIGRldmljZSBJRCBvZiB0aGUgTWVkaWFUZWsgTVQ3OTI4
IEJsdWV0b290aCBjb250cm9sbGVyLg0KPiA+IE1UNzkyOCBpcyB0aGUgbWFya2V0aW5nIG5hbWUg
b2YgdGhlIGNoaXAsIHdoaWNoIGlkZW50aWZpZXMgaXRzZWxmDQo+ID4gYXMNCj4gPiBNVDc5MzUg
KGNoaXAgSUQgMHg3OTM1KSBpbiBoYXJkd2FyZS4NCj4gPiANCj4gPiBUaGUgaGFyZHdhcmUgSUQg
b2YgdGhlIEJsdWV0b290aCBpbnRlcmZhY2UgaXM6DQo+ID4gDQo+ID4gVVNCXFZJRF8wRThEJlBJ
RF9FMDI4Jk1JXzAwDQo+IA0KPiBXZSBub3JtYWxseSByZXF1aXJlIHRoZSBjb250ZW50cyBvZiAv
c3lzL2tlcm5lbC9kZWJ1Zy91c2IvZGV2aWNlcyB0bw0KPiBhdHRlc3QgdGhhdCB0aGUgaGFyZHdh
cmUgZXhpc3RzLg0KDQpTb3JyeSBmb3Igb3Zlcmxvb2tpbmcgdGhpcy4gUGxlYXNlIGlnbm9yZSB0
aGlzIHBhdGNoIGZvciBub3cuDQpJJ2xsIHJlc3VibWl0IGl0IG9uY2UgZ2V0dGluZyB0aGUgdXNi
IGRldmljZSBpbmZvcm1hdGlvbi4NCg0KPiANCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHJp
cyBMdSA8Y2hyaXMubHVAbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiA+IMKgZHJpdmVycy9ibHVl
dG9vdGgvYnR1c2JfbWFpbi5jIHwgNCArKysrDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgNCBpbnNl
cnRpb25zKCspDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvYmx1ZXRvb3RoL2J0dXNi
X21haW4uYw0KPiA+IGIvZHJpdmVycy9ibHVldG9vdGgvYnR1c2JfbWFpbi5jDQo+ID4gaW5kZXgg
N2Q1MTBjMzk5ZWMzLi4zNDlhNDFiOGE0OGYgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ibHVl
dG9vdGgvYnR1c2JfbWFpbi5jDQo+ID4gKysrIGIvZHJpdmVycy9ibHVldG9vdGgvYnR1c2JfbWFp
bi5jDQo+ID4gQEAgLTg1MCw2ICs4NTAsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCB1c2JfZGV2
aWNlX2lkDQo+ID4gcXVpcmtzX3RhYmxlW10gPSB7DQo+ID4gwqDCoMKgwqDCoMKgwqAgeyBVU0Jf
REVWSUNFKDB4MmM3YywgMHg3MDA5KSwgLmRyaXZlcl9pbmZvID0gQlRVU0JfTUVESUFURUsNCj4g
PiB8DQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAN
Cj4gPiBCVFVTQl9XSURFQkFORF9TUEVFQ0ggfSwNCj4gPiANCj4gPiArwqDCoMKgwqDCoMKgIC8q
IE1lZGlhVGVrIE1UNzkyOCAoTVQ3OTM1KSBCbHVldG9vdGggZGV2aWNlcyAqLw0KPiA+ICvCoMKg
wqDCoMKgwqAgeyBVU0JfREVWSUNFKDB4MGU4ZCwgMHhlMDI4KSwgLmRyaXZlcl9pbmZvID0gQlRV
U0JfTUVESUFURUsNCj4gPiB8DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoA0KPiA+IEJUVVNCX1dJREVCQU5EX1NQRUVDSCB9LA0KPiA+ICsNCj4gPiDC
oMKgwqDCoMKgwqDCoCAvKiBBZGRpdGlvbmFsIFJlYWx0ZWsgODcyM0FFIEJsdWV0b290aCBkZXZp
Y2VzICovDQo+ID4gwqDCoMKgwqDCoMKgwqAgeyBVU0JfREVWSUNFKDB4MDkzMCwgMHgwMjFkKSwg
LmRyaXZlcl9pbmZvID0gQlRVU0JfUkVBTFRFSw0KPiA+IH0sDQo+ID4gwqDCoMKgwqDCoMKgwqAg
eyBVU0JfREVWSUNFKDB4MTNkMywgMHgzMzk0KSwgLmRyaXZlcl9pbmZvID0gQlRVU0JfUkVBTFRF
Sw0KPiA+IH0sDQo+ID4gLS0NCj4gPiAyLjQ1LjINCj4gPiANCj4gDQo+IA0KDQpUaGFua3MsDQpD
aHJpcyBMdQ0K

