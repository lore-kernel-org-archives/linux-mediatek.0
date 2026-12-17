Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B0B606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbQcYRmE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kRsJaf6Lh49bg6n+/iAUBisWQ5vevkHlLUT8/DfyluQ=; b=zbQcYRmE3jfggnJozpL48WV4LZ
	TMjqJ6j+QBnaM/G9rcWdivBArWF/SuggQusaW4SPjBvMo9UBxqnX2KsyDkW6tArfpS1Vapg9E9sYq
	ooRnIbFsNqXXuT1HkLQ4vIfbRtBDkXlvQqGOu5rKfPBDZ84mupUw76L9x6z6fuLAmQqsGFvCt27/U
	L1ACqX91SskZfnuDXVU53LsD0PJeAUN7Y1WtgYKL1bVdwhC2qf1kqipB7gvlKS6GrpI54uE+Odu1p
	tabr9tYrApA7eQvskAMALPH0O7xYaPyD5YWHtD1FgF0TPimXW0kFfBjSUp0Q6PbR9FPP0dCZm5mXP
	RMDd25Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6ve-0000000G4Vb-0vgx;
	Thu, 17 Dec 2026 08:33:34 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef22.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6vZ-0000000G4Sh-2ft5;
	Thu, 17 Dec 2026 08:33:32 +0000
X-UUID: 8093ee7af9f411f1a87c2323a98e90a4-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:24bf711b-b5d7-403e-81c2-212fbf21392f,IP:0,U
	RL:0,TC:0,Content:50,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:50
X-CID-META: VersionHash:291e20b,CLOUDID:a4658e2c-bf45-483b-abe2-f568f8e95dac,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:3|15|50|99|-30,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:
	nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,B
	RE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8093ee7af9f411f1a87c2323a98e90a4-20261217
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2053840944; Thu, 17 Dec 2026 16:33:14 +0800
X-UUID: 7d5429b4f9f411f1907ca11d1ee29896-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:e10b29c7-baa5-4842-ab68-a83ec9977765,IP:0,U
	RL:0,TC:0,Content:50,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:50
X-CID-META: VersionHash:e276073,CLOUDID:0dcfe8cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:3|15|50|99|-30,EDM:-3,IP:nil,URL:0,File:130|132|133,
	RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7d5429b4f9f411f1907ca11d1ee29896-20261217
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 1603229327; Thu, 17 Dec 2026 16:33:09 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 17 Dec 2026 16:33:05 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Thu, 17 Dec 2026 16:33:05 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: =?big5?B?V2VuLVpoaSBIdWFuZyAotsCk5afTKQ==?= <Wen-Zhi.Huang@mediatek.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov
	<ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	"Jakub Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	=?big5?B?U2hpLXdlaSBZZWggKLitpGi9bik=?= <Shi-wei.Yeh@mediatek.com>,
	=?big5?B?TWluYW5vIFRzZW5nICi0v7nFwkUp?= <Minano.Tseng@mediatek.com>,
	"Matthias Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Topic: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Index: AQHdjf1WTGhVBawUNki8vT/IsCid4rdg5B17
Date: Thu, 17 Dec 2026 08:33:05 +0000
Message-ID: <51aadd998831417fa3e4441b7c79dab8@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>,<JH0PR03MB780710484EDC7FF2C7DDFB59DA5D2@JH0PR03MB7807.apcprd03.prod.outlook.com>
In-Reply-To: <JH0PR03MB780710484EDC7FF2C7DDFB59DA5D2@JH0PR03MB7807.apcprd03.prod.outlook.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30386.004
x-tm-as-result: No-10--10.054000-8.000000
x-tmase-matchedrid: tkB2VEODQ1cuv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgXQ
	/FHYuDw+He/Upp/4ecRtVWnZex/TYtKRE65aapCPLCUZCoB5ayhMcXTtIy+r5LdQknz6f/hFSkz
	4oiO7IAuXWGr9cJmgVFuz8RZ81JM9H+6T9yph9YRgFLgE7TxyQzrXh1RlDGfghE17EBM1S6J4rZ
	uYvUmyxjf8MHPNq3cEyrzRjZhtElOvngkjHjojpGwZG2qI2OBsWa6vTkKxwrLRSbyPS2HFdyJsZ
	0L4JGotA5sjMuzcYBZ5MplrLPgz95rNoit7uwW7rC9QjLSEp8Si1+hGBJaCT1+FZ6osY68QtexY
	btI/Upg=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--10.054000-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30386.004
x-tm-snts-smtp: 1D3B574054A7F27A17AAD298C5B2A50E1D921653DC3240F4A263CAEF9254F4DD2000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003329_968300_E0CF9641 
X-CRM114-Status: UNSURE (   7.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgNDowNCBQTSBXZW4tWmhpIEh1YW5nDQo8V2VuLVpoaS5I
dWFuZ0BtZWRpYXRlay5jb20+IHdyb3RlOg0KDQo+IEkgdGFrZSBpdCB0aGUgbGluayBjaGVjayBp
cyBwbGFjZWQgaGVyZSwgcmF0aGVyIHRoYW4gYmVmb3JlIHRoZSBmaXJzdA0KPiBNTUlPIGFjY2Vz
cywgc28gdGhhdCBpdCBjb25maXJtcyB0aGUgZGV2aWNlIHN1cnZpdmVkIHRoZSB3aG9sZSBpbml0
DQo+IHNlcXVlbmNlICh0aGUgcG9zdGVkIE1NSU8gd3JpdGVzIGFib3ZlIGNhbid0IHJlcG9ydCBh
IGxvc3QgbGluaykgYmVmb3JlDQo+IGJ1cyBtYXN0ZXJpbmcgYW5kIGludGVycnVwdHMgYXJlIGVu
YWJsZWQuIE1ha2VzIHNlbnNlIHRvIG1lLg0KPg0KPiBSZXZpZXdlZC1ieTogV2VuemhpIEh1YW5n
IDx3ZW4temhpLmh1YW5nQG1lZGlhdGVrLmNvbT4NCg0KWWVzLCB0aGF0IGlzIHRoZSBpbnRlbnQu
IFRoZSBoYW5kbGVycyBhcmUgYWxyZWFkeSByZWdpc3RlcmVkIGF0IHRoYXQNCnBvaW50LCBidXQg
ZXZlcnkgaW50ZXJydXB0IHNvdXJjZSBzdGF5cyBtYXNrZWQgdW50aWwgYWZ0ZXIgdGhlIGNoZWNr
Lg0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcuDQoNCkphY2s=

