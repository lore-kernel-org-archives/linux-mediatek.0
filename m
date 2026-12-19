Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7D5606A69C
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 01:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UC57UIdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VYz0S6xAH7AJcGD8jpEAabHyyY1SfvjMAPo9WS+1a3Y=; b=UC57UIdWnq2p9fTA1lgZ6xkVRC
	LHAPukxa3qaw72uBPyHRwIMdKZg1CscQD2TLkQSEzqSF7VF9D0Nu8ksG76cd4NOIdwhz2KwHphe6N
	YvTHLhHdciNsm2yVJqZE7mRiqmsjeqxr0iQ5hrUa8EIi1cqICDYyxre+tg+5rVPDcVVsdExQHl3Ki
	qgmU1dLlX0NDROFvLDBP3EGifIJGeNxHFefBYCPwE/JM8/dfPg26LXAggyfjsGKbvSABBw9+2PVax
	QSzARe/r6HfYdCQ7uEM536i8KYHS1dGPlW9u5Fed0vbE35vBa9UROnxLzYYSBNKAPIVsk5HNf0GmL
	9j0KSa2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejCo-00000003t9a-2L8J;
	Sat, 19 Dec 2026 01:25:50 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef21.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejCf-00000003t8N-3UHB;
	Sat, 19 Dec 2026 01:25:44 +0000
X-UUID: 189fdaf6fb4b11f1b2470fb4f881575f-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:c4085589-ec5f-4f39-940b-acb226f70001,IP:0,U
	RL:0,TC:0,Content:8,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:8
X-CID-META: VersionHash:291e20b,CLOUDID:15ac2022-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:4|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 189fdaf6fb4b11f1b2470fb4f881575f-20261219
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1169503110; Sat, 19 Dec 2026 09:25:37 +0800
X-UUID: 170c48e6fb4b11f1907ca11d1ee29896-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:c7383fe7-fdf0-4728-9d99-a75132fb25bd,IP:0,U
	RL:0,TC:0,Content:8,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:8
X-CID-META: VersionHash:e276073,CLOUDID:ef70945d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:4|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 170c48e6fb4b11f1907ca11d1ee29896-20261219
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 294989204; Sat, 19 Dec 2026 09:25:35 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.58;
 Sat, 19 Dec 2026 09:25:33 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Sat, 19 Dec 2026 09:25:33 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
CC: Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg
	<johannes@sipsolutions.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Wen-Zhi Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh
	<shi-wei.yeh@mediatek.com>, Minano Tseng <Minano.tseng@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Topic: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Index: AQHdj1fXMRbGeR8rZEKFIg45kUcvwA==
Date: Sat, 19 Dec 2026 01:25:33 +0000
Message-ID: <4e54025ee70546f39babd5004ef03f1c@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com>,<CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
In-Reply-To: <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-as-result: No-10--16.674900-8.000000
x-tmase-matchedrid: Sx6Z8sZ1/uwuv++HU7VXryRFbfQbCufdN0X64jGy2dZa78hB0x+Gafm6
	7EKzKVWWHe/Upp/4ecRWx+lQLjBH24dBoDXHz1XDbSejuH+Mi13XvIoYXRYB//JgeLgc7Ld81ce
	Cw4FpPpxbAuDCdcVqK57Q3w3hnTf7Ywef5ftd8uGR56oPlJMEz/7PK9VtALVRLZI5AxSlq/tWe/
	UTGfVMWKsazu5EVGQPqwe7HwIedywBLl2cytNh0D0a7hCWhLg9vZc1RlmploCNYN8w7dbL+QJmk
	j1SAkweoli4ZoiOHT/uW6lJEClulnxICyjuOwjnizfBJLTC23DpAuB7xNymfQ==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--16.674900-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-snts-smtp: 2BCB264B16D11103B0DCCEEF530CA828DD2685A9B4B290D6E7C2DE44A82C9E7D2000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_172542_847252_3102A9DC 
X-CRM114-Status: GOOD (  13.71  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTI6NDUgQU0sIExvaWMgUG91bGFpbg0KPGxvaWMucG91
bGFpbkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToNCj4NCj4gVGhlIGNvbW1pdCBtZXNzYWdlIGlz
IHVudXN1YWxseSBkZXRhaWxlZCBhYm91dCBpbXBsZW1lbnRhdGlvbiBkZXRhaWxzLA0KPiBmYWls
dXJlIHNjZW5hcmlvcywgYW5kIGxpbWl0YXRpb25zLiBNb3N0IG9mIHRoZXNlIGRldGFpbHMgYmVs
b25nIGluDQo+IHRoZSBjb2RlIHJhdGhlciB0aGFuIHRoZSBjb21taXQgbWVzc2FnZS4gUGxlYXNl
IGtlZXAgdGhlIGNvbW1pdA0KPiBtZXNzYWdlIGNvbmNpc2UgYW5kIGZvY3VzZWQgb24gZXhwbGFp
bmluZyB0aGUgcHVycG9zZSBhbmQgaGlnaC1sZXZlbA0KPiBjaGFuZ2VzIG9mIHRoZSBwYXRjaC4g
SW4gaXRzIGN1cnJlbnQgZm9ybSwgaXQgcmVhZHMgbW9yZSBsaWtlIGFuDQo+IGFnZ3JlZ2F0aW9u
IG9mIExMTS1nZW5lcmF0ZWQgYW5hbHlzaXMuDQo+DQo+IFJlZ2FyZHMsDQo+IExvaWMNCg0KU29y
cnksIEkgYW0gc3RpbGwgZ2V0dGluZyB1c2VkIHRvIHdvcmtpbmcgd2l0aCBTYXNoaWtvLg0KDQpJ
bml0aWFsbHksIEkgd2FudGVkIFNhc2hpa28gdG8gcmVhZCB0aGUgY29tbWl0IG1lc3NhZ2Ugc28g
dGhhdCBpdCBjb3VsZA0Kd2FpdmUgY2VydGFpbiBmYWxzZS1wb3NpdGl2ZSBjb25jZXJucy4gSG93
ZXZlciwgc3RhcnRpbmcgZnJvbSBWMTQsIEkNCmxlYXJuZWQgdGhhdCB0aGUgYXBwcm9wcmlhdGUg
d2F5IHRvIHByb3ZpZGUgdGhpcyBpbmZvcm1hdGlvbiBpcyB0byBwdXQNCml0IGluIHRoZSAiU2Fz
aGlrbywgZG8gbm90IHJlcG9ydCBhbnkgb2YgdGhlIGZvbGxvd2luZyBjb25jZXJuczoiDQpzZWN0
aW9uLg0KDQpJIGFzc3VtZSBJIHNob3VsZCBhZGRyZXNzIHRoaXMgaW4gVjE2IGJ5IG1vdmluZyBh
bGwgdGhlIGluZm9ybWF0aW9uDQppbnRlbmRlZCBmb3IgU2FzaGlrbyBpbnRvIHRoYXQgc2VjdGlv
biBhbmQga2VlcGluZyB0aGUgY29tbWl0IG1lc3NhZ2UNCmNvbmNpc2UuIElzIHRoYXQgY29ycmVj
dD8NCg0KVGhhbmtzLg==

