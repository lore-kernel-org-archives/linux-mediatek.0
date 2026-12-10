Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E92D606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 07:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4NvGeCHX;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=skqxoAKi;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=CekmUw1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mHjTIRvj7doLHcxCOvk5GXUbOeuBsM+ZVNyKRHjpiEQ=; b=4NvGeCHXZbE3wdEnvPns4BCkhS
	BCHoCmDYzy6ut/ueztiOnkhi8LUNUvEDIGZFi4M0SAUcv0hHL9SpwL5ypxtcxX5hO7d+DHmNS+ZSs
	miz6X9YWdkiod+FpRTZjkBihC4944RZ33BAUU1e+ss1eH2/AaGbmL5yKxYHVTeoG8842XSJakQhQD
	VmKhvUiHyQzr32UcrcuUJdUlYntxg3xQjTue8KPOy2hgBtO4h5313ia3kAKIFozCt+lKVWK5YoYE8
	/PBVI05qlbAktn/1vv/6LYniNEyXZsbO/lFIlb1V19irPXmrexDFHDGyieE56j7sqjsKojbkVo+Po
	OEnywcnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYJX-0000000E1bR-3p6u;
	Thu, 10 Dec 2026 07:11:41 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYJT-0000000E1b0-1e2U;
	Thu, 10 Dec 2026 07:11:37 +0000
X-UUID: ec4daa02f46811f1a36277631523a8d6-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=mHjTIRvj7doLHcxCOvk5GXUbOeuBsM+ZVNyKRHjpiEQ=;
	b=skqxoAKi89jPjZvNa4fgNyBTn/pTFymrwyFOWXaS33iu5YP50gJGkuXY9D8uFFeo/+33ijTsbqRSj42oF7vX8BI9l0Jqm3CucmHAiAYlXxXjKWmSggH7xQNmmfv/KIQtC6U4AGPABY9RyGSwvk0TvuXpWVQw41+/+Q+AEESXmBA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:32fd3931-dd69-41dd-93a9-d8ae14a5cdbd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6fb2d5cd-ec13-4375-b529-2a2a9a49d3a4,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ec4daa02f46811f1a36277631523a8d6-20261210
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1081563356; Thu, 10 Dec 2026 00:11:30 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:11:27 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:11:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=soeQnUPmrYDeld7yTm/KQYZ0f66YcIlm44UyPkfnjf9xW+buEpes+YlPq/lItGBeCMM2yA44YdqWpdoXxdT+E/ldmInUbGNwhM2hgEyl/JL+GQgdLPWpSvVUkt7cx29kYziFogjA5s++NL31DyJ7JmaxA+LbnmsI68YsFq4QwOepZNhGJrMoCG6MD1CkuQqt5It4QTrOi1uVnXMdn8XRCi+VpZnm76EbM5HX0IzhF2pb/OmjMfBRJZELx/ZcrG0tI5Mj21luJKgz2scHK6ymT3zRTwTdqzz9pktq5ZZ7qg4s13gHqB3nED54wSgw/wcDYP9t50lG6WW6WbWBkJHXeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHjTIRvj7doLHcxCOvk5GXUbOeuBsM+ZVNyKRHjpiEQ=;
 b=Nwj3Tz5vSZgBRPw+jFixdYg3f14zPQ5QcZ1OR9zEOY9Y88i7AmAPvv2PPGP+V5ga3WOHYNdTfa22eLKYO3TeCEWurIZlMkYXaN9jpHs1RbAKv/bGxFz9cESeroegcNRRoNXWe8qHFr1e+uzbU4XgWa3KWQd09zZBLy3LulCXk/EoBXP4JrgJoJKQMdvhhYaEsud2qPxDyqIzZghylF2SexIqAIVqk7x1pQ5BS4+pPf5Dum4PPHDlauOr34a2Xay1JjTl9MmvqFBxCZ8FV+601oKnPop67qAg/aM7f9ubNWD1siNMBV8b9jurZAA7/6+/GHaY+Y1menKhgMUdy5U9kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHjTIRvj7doLHcxCOvk5GXUbOeuBsM+ZVNyKRHjpiEQ=;
 b=CekmUw1SITBxNsICiJ/HCddNwX4TVMgYv6JfEGRpmfuLfv4c6RO9PjRnhcYJX2SECas8v2/eW5aO4Ovxf4E932r5KAvxAa1bPR1pokRZMCqjWV2qx0Csj+4g6bAm3p4zNyJaxr2k2Y7S8RFKzP2oM/vZr07cm7ms8/Xz+I7xVvA=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by PS1PPF41BF1811A.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:11:24 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:11:24 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "westeri@kernel.org"
	<westeri@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 11/14] thunderbolt: Add platform NHI driver
Thread-Topic: [PATCH v4 11/14] thunderbolt: Add platform NHI driver
Thread-Index: AQHdhJNpJVIepq7J00OjSGyj9wKHMrdUQUAAgAGg6wA=
Date: Thu, 10 Dec 2026 07:11:24 +0000
Message-ID: <156341a377d39a98e801bcd292e8c12871b07a7f.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-12-chunfeng.yun@mediatek.com>
	 <20261209061910.GD210128@black.igk.intel.com>
In-Reply-To: <20261209061910.GD210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|PS1PPF41BF1811A:EE_
x-ms-publictraffictype: Email
client-request-id: 6ed52b18-c641-491f-8f41-ffed3fece501
request-id: 55fbd7ba-2227-45fb-3945-08df568cccf1
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|4143699003|11063799006|5023799004|6133799003|22082099003|18002099003|3023799007|56012099006|10067099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261009220027099003|261028144727099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|261102123227099003;
x-microsoft-antispam-message-info: JkCUZHZo2YAYIWNU3ckPbEIU1Wdy1SziPEqTA5ltau4s7jQtlvTjUdxJQ+7+rdmAML8XJAbjTrzsmnkof2Ecg//wd5In6BYizRUW+atkT6GIdUAOSc+wB2B59sA7+NovnDphWvVMnmPPqJsf1yRQLI30LgzOognTE6UQP/G0pMzCki++1OycdPbJYZlCEpKN/T4rRD/k7oo6NDz/CB8GqilWSc9zcuZh2IndXjBvqZe4/VJVnLzZ67cCA4ZHjIy1csh/uDiV/DAWv/otB91KKi5y+y7WNKOXm7OsksB1bPI6W4gJD9Hi8/gIAHAdk0YB5B7FEQQ5THws3/tIn01gMu0T6nBQknXyD3JmawbEyE1xVDN6P9TQfh1Iv9O5e8tzEFu63PugqHYYZ7JFxJ1+ABIIvvwmnma55t1Q3OeuZ4FqwrGb9ZTZMIgHH576qqyzQ/cvUHAIaqlGQke1a5NjpBI1F6xw2zfY4+0sZF0U62W/+pI0rjYtKXPLOp/Id5lV3MSK2woZQ9H3S1y3MIDajBihuYUKpAtyOXWYRj9kgNny59KTl2MdfVaoflm3Th9SuMBmary57EqsPBsIKqT406HuEH0Pk/KEn3Vc/AH3hfAlD3uxbdVUjKBdF/Q0AEM+yhGCXcQtqQvzr7m3dHPUm1UaANrx3mGU8MmXT+W6dqU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(4143699003)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009220027099003)(261028144727099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cTI3OVZoZUtwbTY2ZEdxWWN1T3JvMy8vQ1RpSm9yVXhZdFgxRHR5VURuYmFI?=
 =?utf-8?B?ck9kMWEwcmpydGhsYjZob0o5THhaTFhnYTYxeUUzM3VNN3VzL3ZadVNhYmxu?=
 =?utf-8?B?TGQ0WTRuS3pyU0UxdXZkWTdCZmFhR2JRTFc3aDVNUWl5NTU1UnVYZnlLOHVl?=
 =?utf-8?B?Q2s5andWUGZGOTNhNkpaZjZpdzBZc2U5WWprbFEvLysvR0E0UlE2K1Z6NC9C?=
 =?utf-8?B?TCtKaGJLWVdIM3JMZ0p4YVJPeHAxSlVaR2hwVnNLcmNEKy9nSjhpR1hhcFRz?=
 =?utf-8?B?cHZNMFg1ZTdrcmVlZEI1YjBRMnJYWmtjR0VaeEZmZHo3QkdKTkRTZjdtUjB3?=
 =?utf-8?B?b3BVOVFRRnFXc1hrV25mRHovSDdIakdqTlg3ZFdRWnZrS0paVFBsV21kUTdP?=
 =?utf-8?B?eTNZbk9ZdWhXbVVoZStxSHBPWFJUR2lPc2hzd2dkeVdLVjZQdzRzeDRtV0po?=
 =?utf-8?B?NjlkNVFidWZ1OGdBQnVSTnVCT2ZXN2lxaDJkT0V0cTdTMlQxUFB1WGR4eDdy?=
 =?utf-8?B?OHNhTHRoS0RwV3Urc3M2cDFSa3h2NGt3Zzc1UmVMdm5mTjBwUWxVd0hNTXJU?=
 =?utf-8?B?WHdRL2NQYUxGM3pvMHZGamZpSERESFNhQ05OSTlQYVVJVHR0M3pjaUVFRks5?=
 =?utf-8?B?dHQzOFVva0VRRTBIQXV2T1hkYU1YeEdKWWgrYy9qdGlUTnZLTlRrS255enJa?=
 =?utf-8?B?Z1BKYzBqUSs5ekdiU29PSUFtbkU1RGVQRWllVTdVemI5S2dIMHU1c253cXkw?=
 =?utf-8?B?VHBWTytQTjZ5L0d6UnplWFdNVGpzNmszMm9oQlFXaWxRVWN2WEE2NlB1dkZi?=
 =?utf-8?B?MzVmME92OEtpSURMMmVXVGRnRXd4TUZqeHVwWkluU0xsdkxUSDlQck1sRGFW?=
 =?utf-8?B?Skh2WjhWUFkyeFlNVytaMmdVU0hsWWdqQ09jVVdEekVMbWg0YjdDd25UWFkz?=
 =?utf-8?B?dnJkYUF3bStOVDJYN20vUDNqckpxYW5mcUh2VU9ZM2c0VU1VNFA4U2tnb0s0?=
 =?utf-8?B?K2doVXp2T0VJaHpOakdoODlyUXR5ZTJHZ2sxRURmdGhtS0tEeHF3ZDMycWdw?=
 =?utf-8?B?UW9meHdQUC9ZMEY5NFQ0S1RtTDZZb21kcUx4SmpraFlyN1FIaE9Vd3dta0Ji?=
 =?utf-8?B?OGRvZDRpM2FuazQ5NEU4TFBEZjJ3N2kyYThEWGVoTzRKcFBxZURtUU5kc29L?=
 =?utf-8?B?cDdrSk9sZnJtMk83bnlCQW1SVmtVcW91eXdzMCtZOFo2Um5zZUw3SE5WeEZG?=
 =?utf-8?B?ZmFGYUVKN211YVJHU0lPSlE5elFRL3NRUVhRWDFLb0JkVm5iSlVibTlFZ2JU?=
 =?utf-8?B?NkNKOWQwYmNTNzR2Q2VlRnVVZ3BUTHR0b1FTSkRVeXN5Zk1nQXVXdTFkYVlB?=
 =?utf-8?B?MEdValdaUXliclpVa1ArdGYwMTBrRU8wQTlpOGV4YzE4aGpNVjdSdUczQzdQ?=
 =?utf-8?B?N0txeWRkQ2tCYUxqWkxOVDQ0QUU5RE1DM3hlTVZ5dGVxMFlhcEFCSktyN3Zx?=
 =?utf-8?B?d0dvMDVnVXphaE9hZmg2MmYrVWptUFdLTnhFK3JPTWtpWHB0dzlhUEVpRTlr?=
 =?utf-8?B?eStLTFE3UHNYNkgwdUdHbG5jelBML1RkKzJnRmdxN045L2ZRN1hrQldBRU82?=
 =?utf-8?B?bzhWZ3pQelFsdUY0ZmpEMFZtUVVLV04xVGZSYWVraVJYV3NNMlFBaXVtYzRP?=
 =?utf-8?B?Tk54emlVMnU5NHBpcnhUVExvWHlxSlFxVW9TenloU2RFL1dvWUk0Z29uemZB?=
 =?utf-8?B?S1RxZzZpejlPSS9sdUFaSHVIZUhwUFJXTlVvZFc2Yjk0STI1Y0RodFRPQi9C?=
 =?utf-8?B?U0RFQUxKaWR4dENSUnZqQU5aRGtMeVFzWml4UzRTTVJuVHZ2Vm5xUGlnUnFX?=
 =?utf-8?B?dVBaVUd6dVlDQzFXQlhBMWMxQmRUVHA0RlF3TWJyZkNhTFVpZGZHb1ZnaWdu?=
 =?utf-8?B?cFdJSldlRmVNcDlkOSt3b0N5UmovK3cxSHRtVEZyN09xR1ZQazQ0WEN1RDY5?=
 =?utf-8?B?dFNsVDdWMVY2dVV2bTVIaVZjM1BNcFFhRWJNOURZUkpRV3ZVSDFka0prZzIy?=
 =?utf-8?B?TWRUeHBPaFlSSzlrS0RETmZyM2JSTGhnODZBdWNqRGI5Y1RJOGJuVzBTMnNH?=
 =?utf-8?B?VFI0bXpneDNFazBRRzJ4U3hkOURLcFpERHVCT0F3aU1zanFNeVVISUIxaVBM?=
 =?utf-8?B?YWltdk5XbGgzV3NzVjNtMlFnMkZwNFlPQ2ZrMGQyQnlOT3FIYmh6anM3MzJi?=
 =?utf-8?B?MkttcVAreUpoZHY1ZGJOVnBGQWVkcEN6N3I4Z2dyZXJDa2RhZTJQZENJZGJ2?=
 =?utf-8?B?SzRWTnJmNTEvR1pnQllFM2ZJTkF1Wk8waEVnN2lJLzVXZHNTUXRydU5aaUM3?=
 =?utf-8?Q?rD4FO3d8n+AJLvKY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <77FD212B5069BD4CA7B994E22D6A76DD@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kY2EjsL0iQswzwKFiBKHCgJlYvAS9gZ1Hhq7XXGIqTSr9utzCMwsDVueUQ+kwM8KZ3+G20AeyiJ1le9UyGcqbOilTKKaLMs6Mr5knjGcCoiDxW3Hr9oyVLNJehtQdF7zd11tY5SRanJjQ1YkHvWv53XECEKtBYUZCmqu/5LWunMCYwMlB09Z7qcXQyEYNwhU17ybGrPkl22AAK6wDIm6hvuAdSvx3KZhrLwOX2pM6bRF27bvTRZwHP/v7zxaFIXq+1Rp9Gr+YHp0NucEdb3Z5FuHqiAsnYJ2MjVfrdqH2SS0zdhoNGradL3Qp0AdztTaiD04J+mzkXm7XkqbJixVRA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55fbd7ba-2227-45fb-3945-08df568cccf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:11:24.3329
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EDi8gjmoNxUGfSFgm12QCz9hAUfp9YtzzD9qQlegJAOc8ivazd3n6MekHII+w4taOYt0pNXYqAmKM4wS2M0eK2MvrRFogCE9NbLDujGqZO0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF41BF1811A
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_231135_517665_656EB9D6 
X-CRM114-Status: GOOD (  28.19  )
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

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDA3OjE5ICswMTAwLCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6
DQo+IEhpLA0KPiANCj4gT24gU2F0LCBEZWMgMDUsIDIwMjYgYXQgMDQ6MzM6MzZQTSArMDgwMCwg
Q2h1bmZlbmcgWXVuIHdyb3RlOg0KPiA+IEhpc3RvcmljYWxseSwgdGhlIFRodW5kZXJib2x0L1VT
QjQgTmF0aXZlIEhvc3QgSW50ZXJmYWNlIChOSEkpDQo+ID4gY29udHJvbGxlciBoYXMgYmVlbiBl
eHBvc2VkIGFzIGEgUENJIGRldmljZSBoYW5kbGVkIGJ5IHBjaS5jLg0KPiA+IEhvd2V2ZXIsIHNv
bWUgU29DcyAoc3VjaCBhcyBNZWRpYVRlayBtdDg5MDEvbXQ4OTkyKSBpbnRlZ3JhdGUNCj4gPiB0
aGUgTkhJIGFzIGEgbWVtb3J5LW1hcHBlZCBwbGF0Zm9ybSBkZXZpY2UgZGVzY3JpYmVkIHZpYSBB
Q1BJLg0KPiA+IA0KPiA+IFRvIHN1cHBvcnQgcGxhdGZvcm0tYXR0YWNoZWQgTkhJIGNvbnRyb2xs
ZXJzOg0KPiA+IA0KPiA+IEludHJvZHVjZSBwbGF0Zm9ybS5jIHRvIHJlZ2lzdGVyIGEgcGxhdGZv
cm0gZHJpdmVyIG1hdGNoaW5nDQo+ID4gIkFDUEkwMDE1IiAoQUNQSSkuIEJlY2F1c2UgdGhlIHBy
aW1hcnkgaW50ZXJydXB0IGlzIGhhbmRsZWQNCj4gPiBnZW5lcmljYWxseSBieSB0aGUgTkhJIGNv
cmUsIG5vIGN1c3RvbSBzdHJ1Y3QgdGJfbmhpX29wcw0KPiA+IGhvb2tzIGFyZSByZXF1aXJlZC4N
Cj4gPiANCj4gPiBTdXBwb3J0IGFuIG9wdGlvbmFsIGRlZGljYXRlZCB3YWtlIGludGVycnVwdDog
b24gaW50ZWdyYXRlZCBTb0NzLA0KPiA+IHRoZSBNQUMvUEhZIHJlc2lkZSBpbiBhIHBvd2VyIGRv
bWFpbiB3aG9zZSBjbG9ja3MgYW5kIHBvd2VyIGNhbiBiZQ0KPiA+IGdhdGVkIGR1cmluZyBzbGVl
cCwgcHJldmVudGluZyB0aGUgcHJpbWFyeSBOSEkgaW50ZXJydXB0IGZyb20NCj4gPiBhY3Rpbmcg
YXMgYSB3YWtldXAgc291cmNlOyBzbyBhZGQgYW4gb3B0aW9uYWwgZGVkaWNhdGVkIHdha2V1cA0K
PiA+IGludGVycnVwdCB3aGljaCBjb21lcyBmcm9tIHRoZSBhbHdheXMtb24gcG93ZXIgZG9tYWlu
OyBpdCBpcw0KPiA+IGltcGxlbWVudGF0aW9uIHNwZWNpZmljLg0KPiA+IA0KPiA+IFNpZ25lZC1v
ZmYtYnk6IENodW5mZW5nIFl1biA8Y2h1bmZlbmcueXVuQG1lZGlhdGVrLmNvbT4NCj4gPiAtLS0N
Cj4gPiB2NDogY2hhbmdlczoNCj4gPiAqIERyb3AgbmhpX3BsYXRmb3JtX2RlZmF1bHRfb3BzDQo+
ID4gKiBBZGQgc3RydWN0IHRiX25oaV9wbGF0Zm9ybQ0KPiA+ICogRHJvcCBwcmltYXJ5IGlycSBy
ZWdpc3RlciBhbmQgaGFuZGxlIHdha2UgaXJxDQo+ID4gKiBUZWFyZG93biB2aWEgdGJfbmhpX3Jl
bW92ZQ0KPiA+ICogRHJvcCBwbV9ydW50aW1lX3Jlc3VtZSBpbiBuaGlfc3VzcGVuZA0KPiA+IA0K
PiA+IHYzIGNoYW5nZXM6DQo+ID4gKiBBZGRlZCAnZGVwZW5kcyBvbiBBQ1BJJyB0byBDT05GSUdf
VVNCNF9QTEFURk9STS4NCj4gPiAqIERyb3AgT0YgbWF0Y2hpbmcuDQo+ID4gKiBSdW50aW1lIFBN
IEZpeCBpbiBTdXNwZW5kLg0KPiA+ICogQ2xlYW5lciBXYWtlIElSUSBIYW5kbGluZy4NCj4gPiAq
IEtlcm5lbCBDb2RpbmcgQ2xlYW51cHMuDQo+ID4gDQo+ID4gdjIgY2hhbmdlczoNCj4gPiAqIEFk
ZGVkIENPTkZJR19VU0I0X1BMQVRGT1JNIHRvIGJ1aWxkIHRoZSBwbGF0Zm9ybSBkcml2ZXIgYXMg
YQ0KPiA+IHNlcGFyYXRlDQo+ID4gwqAgbW9kdWxlICh0aHVuZGVyYm9sdF9wbGF0Zm9ybS5rbyks
IGluc3RlYWQgb2Ygc3RhdGljYWxseSBlbWJlZGRpbmcNCj4gPiBpdA0KPiA+IMKgIGludG8gdGh1
bmRlcmJvbHQuby4NCj4gPiAqIFJlbmFtZWQgcGxhdC5jIHRvIHBsYXRmb3JtLmMsIHJlbmFtZWQg
aW50ZXJuYWwgZnVuY3Rpb25zIGZyb20NCj4gPiBuaGlfcGxhdF8qDQo+ID4gwqAgdG8gbmhpX3Bs
YXRmb3JtXyosIGFuZCB1cGRhdGVkIHRoZSBEZXZpY2UgVHJlZSBjb21wYXRpYmxlIHN0cmluZw0K
PiA+IGZyb20NCj4gPiDCoCAidGh1bmRlcmJvbHQtcGxhdGZvcm0iIHRvICJ1c2I0LW5oaS1wbGF0
Zm9ybSIuDQo+ID4gKiBSZW1vdmVkIGRvbWFpbiBsaWZlY3ljbGUgY2hhbmdlcyAoZG9tYWluLmMp
IGFuZCBQQ0kgZHJpdmVyDQo+ID4gY2xlYW51cHMNCj4gPiDCoCAocGNpLmMpIGZyb20gdGhpcyBw
YXRjaCwgaGFuZGxlZCBieSBwcmV2aW91cyBwYXRjaGVzLg0KPiA+ICogU3F1YXNoZWQgdGhlIG9w
dGlvbmFsIGRlZGljYXRlZCB3YWtlIElSUSBzdXBwb3J0IChwcmV2aW91c2x5IGENCj4gPiBzZXBh
cmF0ZQ0KPiA+IMKgIHBhdGNoIGluIHYxKSBkaXJlY3RseSBpbnRvIHRoaXMgcGF0Y2guDQo+ID4g
KiBSZXBsYWNlZCB0aGUgY3VzdG9tIGxvY2FsIElTUiB3aXRoIHRoZSBzaGFyZWQgdGJfbmhpX2lz
cigpLA0KPiA+IGFkb3B0ZWQNCj4gPiDCoCB0aGUgcmVuYW1lZCB0Yl9uaGlfcHJvYmUoKSAvIHRi
X25oaV9zaHV0ZG93bigpIC8gdGJfbmhpX3BtX29wcw0KPiA+IMKgIGludGVyZmFjZXMsIGFuZCBh
ZGRlZCAtRVBST0JFX0RFRkVSIGhhbmRsaW5nIGZvciB0aGUgd2FrZSBJUlEuDQo+ID4gLS0tDQo+
ID4gwqBkcml2ZXJzL3RodW5kZXJib2x0L0tjb25maWfCoMKgwqAgfMKgIDEwICsrKw0KPiA+IMKg
ZHJpdmVycy90aHVuZGVyYm9sdC9NYWtlZmlsZcKgwqAgfMKgwqAgMyArDQo+ID4gwqBkcml2ZXJz
L3RodW5kZXJib2x0L3BsYXRmb3JtLmMgfCAxNTUNCj4gPiArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysNCj4gPiDCoDMgZmlsZXMgY2hhbmdlZCwgMTY4IGluc2VydGlvbnMoKykNCj4g
PiDCoGNyZWF0ZSBtb2RlIDEwMDY0NCBkcml2ZXJzL3RodW5kZXJib2x0L3BsYXRmb3JtLmMNCj4g
PiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9LY29uZmlnDQo+ID4gYi9k
cml2ZXJzL3RodW5kZXJib2x0L0tjb25maWcNCj4gPiBpbmRleCA4MDk2MDU1NWEzNjQuLjJjZjE5
OTdkNDUwOCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L0tjb25maWcNCj4g
PiArKysgYi9kcml2ZXJzL3RodW5kZXJib2x0L0tjb25maWcNCj4gPiBAQCAtMjgsNiArMjgsMTYg
QEAgY29uZmlnIFVTQjRfUENJDQo+ID4gwqAJwqAgVG8gY29tcGlsZSB0aGlzIGRyaXZlciBhIG1v
ZHVsZSwgY2hvb3NlIE0gaGVyZS4gVGhlDQo+ID4gbW9kdWxlIHdpbGwgYmUNCj4gPiDCoAnCoCBj
YWxsZWQgdGh1bmRlcmJvbHRfcGNpLg0KPiA+IMKgDQo+ID4gK2NvbmZpZyBVU0I0X1BMQVRGT1JN
DQo+ID4gKwl0cmlzdGF0ZSAiU3VwcG9ydCBmb3IgcGxhdGZvcm0gVVNCNCBhbmQgVGh1bmRlcmJv
bHQNCj4gPiBjb250cm9sbGVycyINCj4gPiArCWRlcGVuZHMgb24gQUNQSQ0KPiA+ICsJaGVscA0K
PiA+ICsJwqAgU2F5IFkgaGVyZSB0byBhZGQgc3VwcG9ydCBmb3IgdGhlIFVTQjQgYW5kIFRodW5k
ZXJib2x0DQo+ID4gaG9zdCByb3V0ZXJzDQo+ID4gKwnCoCBlbnVtZXJhdGVkIHZpYSBBQ1BJIChz
dWNoIGFzIGRldmljZXMgbWF0Y2hpbmcgQUNQSTAwMTUpLg0KPiA+ICsNCj4gPiArCcKgIFRvIGNv
bXBpbGUgdGhpcyBkcml2ZXIgYXMgYSBtb2R1bGUsIGNob29zZSBNIGhlcmUuIFRoZQ0KPiA+IG1v
ZHVsZSB3aWxsIGJlDQo+ID4gKwnCoCBjYWxsZWQgdGh1bmRlcmJvbHRfcGxhdGZvcm0uDQo+ID4g
Kw0KPiA+IMKgY29uZmlnIFVTQjRfQ09ORklHRlMNCj4gPiDCoAlkZWZfdHJpc3RhdGUgVVNCNA0K
PiA+IMKgCWRlcGVuZHMgb24gQ09ORklHRlNfRlMgJiYgIShVU0I0PXkgJiYgQ09ORklHRlNfRlM9
bSkNCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9NYWtlZmlsZQ0KPiA+IGIv
ZHJpdmVycy90aHVuZGVyYm9sdC9NYWtlZmlsZQ0KPiA+IGluZGV4IGE1NjNiZjJiMDM0NS4uMzM0
ZmE0ZWJkZmM4IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvTWFrZWZpbGUN
Cj4gPiArKysgYi9kcml2ZXJzL3RodW5kZXJib2x0L01ha2VmaWxlDQo+ID4gQEAgLTgsNiArOCw5
IEBAIHRodW5kZXJib2x0LW9ianMgKz0gdXNiNF9wb3J0Lm8gbnZtLm8gcmV0aW1lci5vDQo+ID4g
cXVpcmtzLm8gY2x4Lm8NCj4gPiDCoG9iai0ke0NPTkZJR19VU0I0X1BDSX0gKz0gdGh1bmRlcmJv
bHRfcGNpLm8NCj4gPiDCoHRodW5kZXJib2x0X3BjaS15IDo9IHBjaS5vIGljbS5vDQo+ID4gwqAN
Cj4gPiArb2JqLSR7Q09ORklHX1VTQjRfUExBVEZPUk19ICs9IHRodW5kZXJib2x0X3BsYXRmb3Jt
Lm8NCj4gPiArdGh1bmRlcmJvbHRfcGxhdGZvcm0teSA6PSBwbGF0Zm9ybS5vDQo+ID4gKw0KPiA+
IMKgdGh1bmRlcmJvbHQtJHtDT05GSUdfQUNQSX0gKz0gYWNwaS5vDQo+ID4gwqB0aHVuZGVyYm9s
dC0kKENPTkZJR19ERUJVR19GUykgKz0gZGVidWdmcy5vDQo+ID4gwqB0aHVuZGVyYm9sdC0kKENP
TkZJR19VU0I0X0NPTkZJR0ZTKSArPSBjb25maWdmcy5vDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvdGh1bmRlcmJvbHQvcGxhdGZvcm0uYw0KPiA+IGIvZHJpdmVycy90aHVuZGVyYm9sdC9wbGF0
Zm9ybS5jDQo+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiBpbmRleCAwMDAwMDAwMDAwMDAu
LmNlM2JiNjU1NDNjMQ0KPiA+IC0tLSAvZGV2L251bGwNCj4gPiArKysgYi9kcml2ZXJzL3RodW5k
ZXJib2x0L3BsYXRmb3JtLmMNCj4gPiBAQCAtMCwwICsxLDE1NSBAQA0KPiA+ICsvLyBTUERYLUxp
Y2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMA0KPiA+ICsvKg0KPiA+ICsgKiBUaHVuZGVyYm9sdCBk
cml2ZXIgLSBOSEkgZHJpdmVyIChQbGF0Zm9ybSBidXMgc3BlY2lmaWMNCj4gPiBpbXBsZW1lbnRh
dGlvbikNCj4gDQo+IEp1c3Q6DQo+IA0KPiBQbGF0Zm9ybSBidXMgc3BlY2lmaWMgTkhJIGltcGxl
bWVudGF0aW9uDQpBQ0sNCj4gDQo+IA0KPiA+ICsgKg0KPiA+ICsgKiBBdXRob3I6IENodW5mZW5n
IFl1biA8Y2h1bmZlbmcueXVuQG1lZGlhdGVrLmNvbT4NCj4gPiArICovDQo+ID4gKw0KPiA+ICsj
aW5jbHVkZSA8bGludXgvYWNwaS5oPg0KPiA+ICsjaW5jbHVkZSA8bGludXgvaW50ZXJydXB0Lmg+
DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9lcnJuby5oPg0KPiA+ICsjaW5jbHVkZSA8bGludXgvcGxh
dGZvcm1fZGV2aWNlLmg+DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9wbV9ydW50aW1lLmg+DQo+ID4g
KyNpbmNsdWRlIDxsaW51eC9wbV93YWtlaXJxLmg+DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9zbGFi
Lmg+DQo+ID4gKw0KPiA+ICsjaW5jbHVkZSAibmhpLmgiDQo+ID4gKyNpbmNsdWRlICJ0Yi5oIg0K
PiA+ICsNCj4gPiArLyoqDQo+ID4gKyAqIHN0cnVjdCB0Yl9uaGlfcGxhdGZvcm0gLSBOSEkgZGV2
aWNlIGNvbm5lY3RlZCBvdmVyIHBsYXRmb3JtIGJ1cw0KPiA+ICsgKiBAbmhpOiBUaHVuZGVyYm9s
dCBuYXRpdmUgaG9zdCBpbnRlcmZhY2UuDQo+ID4gKyAqIEB3YWtlX2lycTogT3B0aW9uYWwgZGVk
aWNhdGVkIHdha2V1cCBpbnRlcnJ1cHQuDQo+ID4gKyAqLw0KPiA+ICtzdHJ1Y3QgdGJfbmhpX3Bs
YXRmb3JtIHsNCj4gPiArCXN0cnVjdCB0Yl9uaGkgbmhpOw0KPiA+ICsJaW50IHdha2VfaXJxOw0K
PiA+ICt9Ow0KPiA+ICsNCj4gPiArc3RhdGljIGlubGluZSBzdHJ1Y3QgdGJfbmhpX3BsYXRmb3Jt
ICpuaGlfdG9fcGxhdGZvcm0oc3RydWN0DQo+ID4gdGJfbmhpICpuaGkpDQo+ID4gK3sNCj4gPiAr
CXJldHVybiBjb250YWluZXJfb2YobmhpLCBzdHJ1Y3QgdGJfbmhpX3BsYXRmb3JtLCBuaGkpOw0K
PiA+ICt9DQo+ID4gKw0KPiA+ICtzdGF0aWMgaW50IG5oaV9wbGF0Zm9ybV9wcm9iZShzdHJ1Y3Qg
cGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiA+ICt7DQo+ID4gKwlzdHJ1Y3QgZGV2aWNlICpkZXYg
PSAmcGRldi0+ZGV2Ow0KPiA+ICsJc3RydWN0IHRiX25oaV9wbGF0Zm9ybSAqbmhpX3BsYXQ7DQo+
ID4gKwlzdHJ1Y3QgdGJfbmhpICpuaGk7DQo+ID4gKwlpbnQgcmV0Ow0KPiA+ICsNCj4gPiArCW5o
aV9wbGF0ID0gZGV2bV9remFsbG9jX29iaihkZXYsICpuaGlfcGxhdCk7DQo+ID4gKwlpZiAoIW5o
aV9wbGF0KQ0KPiA+ICsJCXJldHVybiAtRU5PTUVNOw0KPiA+ICsNCj4gPiArCW5oaSA9ICZuaGlf
cGxhdC0+bmhpOw0KPiA+ICsJbmhpLT5kZXYgPSBkZXY7DQo+ID4gKw0KPiA+ICsJbmhpLT5pb2Jh
c2UgPSBkZXZtX3BsYXRmb3JtX2lvcmVtYXBfcmVzb3VyY2UocGRldiwgMCk7DQo+ID4gKwlpZiAo
SVNfRVJSKG5oaS0+aW9iYXNlKSkNCj4gPiArCQlyZXR1cm4gUFRSX0VSUihuaGktPmlvYmFzZSk7
DQo+ID4gKw0KPiA+ICsJcmV0ID0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAwKTsNCj4gPiArCWlm
IChyZXQgPCAwKQ0KPiA+ICsJCXJldHVybiByZXQ7DQo+IA0KPiBEcm9wIHRoZSBlbXB0eSBsaW5l
Lg0KQUNLDQo+IA0KPiA+ICsNCj4gPiArCW5oaS0+aXJxID0gcmV0Ow0KPiA+ICsNCj4gPiArCS8q
DQo+ID4gKwkgKiBTaW5jZSB0aGUgd2FrZSBpbnRlcnJ1cHQgaXMgaW1wbGVtZW50YXRpb24gc3Bl
Y2lmaWMsDQo+ID4gbWFrZSBpdA0KPiA+ICsJICogb3B0aW9uYWwuDQo+ID4gKwkgKi8NCj4gPiAr
CXJldCA9IHBsYXRmb3JtX2dldF9pcnFfb3B0aW9uYWwocGRldiwgMSk7DQo+ID4gKwlpZiAocmV0
IDwgMCAmJiByZXQgIT0gLUVOWElPKQ0KPiA+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwg
cmV0LCAiZmFpbGVkIHRvIGdldCB3YWtlDQo+ID4gSVJRXG4iKTsNCj4gDQo+IFRoaXMgb25lIHNh
eXMgIklSUSIgdGhlIG90aGVyIHNheXMgImludGVycnVwdCIgSSBzdWdnZXN0IHVzZQ0KPiAiaW50
ZXJydXB0IiBpbg0KPiBib3RoLg0KQUNLDQo+IA0KPiA+ICsJaWYgKHJldCA+IDApDQo+ID4gKwkJ
bmhpX3BsYXQtPndha2VfaXJxID0gcmV0Ow0KPiA+ICsNCj4gPiArCXBtX3J1bnRpbWVfc2V0X2Fj
dGl2ZShkZXYpOw0KPiA+ICsJcG1fcnVudGltZV9nZXRfbm9yZXN1bWUoZGV2KTsNCj4gPiArCXBt
X3J1bnRpbWVfZW5hYmxlKGRldik7DQo+ID4gKw0KPiA+ICsJLyogRW5hYmxlIHN5c3RlbSB3YWtl
dXAgY2FwYWJpbGl0eSAqLw0KPiANCj4gVGhpcyBvbmUgaXMgY29tcGxldGVseSB1c2VsZXNzIGNv
bW1lbnQuDQpBQ0sNCj4gDQo+ID4gKwlkZXZpY2Vfc2V0X3dha2V1cF9jYXBhYmxlKGRldiwgdHJ1
ZSk7DQo+ID4gKw0KPiA+ICsJaWYgKG5oaV9wbGF0LT53YWtlX2lycSkgew0KPiA+ICsJCXJldCA9
IGRldl9wbV9zZXRfZGVkaWNhdGVkX3dha2VfaXJxKGRldiwgbmhpX3BsYXQtDQo+ID4gPndha2Vf
aXJxKTsNCj4gPiArCQlpZiAocmV0KSB7DQo+ID4gKwkJCWRldl9lcnJfcHJvYmUoZGV2LCByZXQs
DQo+ID4gKwkJCQnCoMKgwqDCoMKgICJmYWlsZWQgdG8gc2V0IHdha2UNCj4gPiBpbnRlcnJ1cHQg
JWRcbiIsDQo+ID4gKwkJCQnCoMKgwqDCoMKgIG5oaV9wbGF0LT53YWtlX2lycSk7DQo+ID4gKwkJ
CWdvdG8gd2FrZV9pcnFfZXJyOw0KPiA+ICsJCX0NCj4gPiArCX0NCj4gPiArDQo+ID4gKwlyZXQg
PSB0Yl9uaGlfcHJvYmUobmhpKTsNCj4gPiArCWlmIChyZXQpDQo+ID4gKwkJZ290byBwcm9iZV9l
cnI7DQo+ID4gKw0KPiA+ICsJZGV2aWNlX2VuYWJsZV9hc3luY19zdXNwZW5kKGRldik7DQo+ID4g
Kw0KPiANCj4gRHJvcCB0aGUgZW1wdHkgbGluZS4NCkFDSw0KPiANCj4gPiArCXJldHVybiAwOw0K
PiA+ICsNCj4gPiArcHJvYmVfZXJyOg0KPiA+ICsJaWYgKG5oaV9wbGF0LT53YWtlX2lycSkNCj4g
PiArCQlkZXZfcG1fY2xlYXJfd2FrZV9pcnEoZGV2KTsNCj4gPiArDQo+ID4gK3dha2VfaXJxX2Vy
cjoNCj4gPiArCWRldmljZV9zZXRfd2FrZXVwX2NhcGFibGUoZGV2LCBmYWxzZSk7DQo+ID4gKwlw
bV9ydW50aW1lX3B1dF9ub2lkbGUoZGV2KTsNCj4gPiArCXBtX3J1bnRpbWVfZGlzYWJsZShkZXYp
Ow0KPiA+ICsJcG1fcnVudGltZV9zZXRfc3VzcGVuZGVkKGRldik7DQo+IA0KPiBBZGQgZW1wdHkg
bGluZSA7LSkNCk9LLg0KDQpUaGFua3MNCj4gDQo+ID4gKwlyZXR1cm4gcmV0Ow0KPiA+ICt9DQo+
ID4gKw0KDQo=

