Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89BB606A337
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 08:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VAJ+0Y7T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R7m1tt2kBfGnMpZNNJ2Z/PiKVf6ieZjujSPT3pydivA=; b=VAJ+0Y7TpNqAJNzJXkYdN7dzJZ
	WfpXq7zWDjRVuJEWJJ2yi97o4H+LH5Ywh8qbBB8VqY0lvEmXIkDJs+D4xO0gmL4C9o02L6JbleOwh
	MSVSUHiPThMT0rFPpAsQcM23bilFAdt8mVMPY70whBZI0pBnkGkJPTbPTorQV++pxBN7rM2W459wh
	WOvy4He2a2TiXtYUQu1Rek4g3Nf+kfh3VNx1A5kPJnY29cFKN3fR5VUEpI+oaHrHOrDv4YaEaDm6D
	7azV9J7AA6Zz3EfnJYCqtbGNAdHqUgfOQH69zd34hXTa6MtZG0xnCmXHBFiidXfwoNXhLBv7X3HAS
	LeH0FGgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNbW-00000009rIt-2aFt;
	Tue, 15 Dec 2026 08:09:46 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef22.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNbR-00000009rHO-3qUX;
	Tue, 15 Dec 2026 08:09:44 +0000
X-UUID: da9ba54ef85e11f1a87c2323a98e90a4-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:52345b96-9429-43e8-b19b-4c73178cd3c9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:d0187480-c576-464b-9e08-55dc2457f29e,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: da9ba54ef85e11f1a87c2323a98e90a4-20261215
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 926020227; Tue, 15 Dec 2026 16:09:30 +0800
X-UUID: d7e20c76f85e11f1ac5ad32317dbfffb-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:2378d38c-3ded-4deb-ae8d-ef4341f3e7c4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:5344d365-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d7e20c76f85e11f1ac5ad32317dbfffb-20261215
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 226531310; Tue, 15 Dec 2026 16:09:25 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:09:24 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:09:24 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "loic.poulain@oss.qualcomm.com" <loic.poulain@oss.qualcomm.com>,
	"ryazanov.s.a@gmail.com" <ryazanov.s.a@gmail.com>,
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "wen-zhi.huang@mediatek.com"
	<wen-zhi.huang@mediatek.com>, "shi-wei.yeh@mediatek.com"
	<shi-wei.yeh@mediatek.com>, "Minano.tseng@mediatek.com"
	<Minano.tseng@mediatek.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "angelogioacchino.delregno@collabora.com"
	<angelogioacchino.delregno@collabora.com>, "horms@kernel.org"
	<horms@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, "Yu. Robert (GSM)"
	<robert_yu@compal.com>, "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Topic: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Index: AQHdjGuYmTUgRqH270CRC9HNZ7f8RQ==
Date: Tue, 15 Dec 2026 08:09:24 +0000
Message-ID: <f1f6033cbe964c20823a3aea4ebfa690@compal.com>
References: <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>,<179716256100.3136.12745445285474856971@kernel.org>
In-Reply-To: <179716256100.3136.12745445285474856971@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10--29.635400-8.000000
x-tmase-matchedrid: dybCXexmJ0guv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgKF
	pf1LqO8KkyzJMuTpdeviCKEWLpl9v4uNYSdRzFBFNq0SUe/7wvCFIyPjx+3RIBAHN0sLDuYLnr+
	dWxpk8EhKe2YM4VhOOKmBSafjmNit3LucSTGO69xv0HRrhcX/T4HV87ajhAZwS5lPOmoQTkcipA
	AKn7ngNJEmr91QuM9Zia/x/HHE2ioCD475zodcZIxqvIIg1trzMkenlgcF3EbONBW/Svqiissjo
	x3JCn5q2agkMppXv0ngFZXTjxdNeckt5UbI9aFv5enkh7Jrzn7riyrp6RgprZ4zNUsxUVyf1ceC
	w4FpPpx0GOgwQ+Y9+BX6MHWGSnIYGPW4Rq3R/RcKonRFsndtvemlj3mhNSlqz8XLYGqis+FC+TN
	iJb0JucAbn4+Knqo8pQPGvdPCGoeEmZzp4qZuBgs6eGQ6Ral9exd6SR339H/lfEYnNARocuFqRH
	DSl7ywqqOZUKpH8yRZMAkz9lim55FvrXxuNF7xQTmYeM9tXLpMcXTtIy+r5B+7SZ6NGLpttMVLk
	kmFLx5iucRSCnw71wcGLP5dl1awAnQboLvwkNL9IVvj4uwqLETrh3TFw9fF3aISLLkEWjuzGsNH
	CfcBF3/kVcoy8KWFdSE/9pCxSLwm1aTsEdczBYST8QI3Zwbvfq7xWexVq1ygHAz7u3gIQZgRs3j
	nE6b/0PrEu9fgzggQDizRnrt93b/a0nd+hIFCwPd9fpjXfbCbO4JBlqCmN+kC4HvE3KZ9
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--29.635400-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 0A4CCA39A678363C18315ED51097E8C7C3A8A50EC3CD5821D509FA692E9F4FBB2000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_000942_295489_FEE7C0F1 
X-CRM114-Status: GOOD (  39.87  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgNzo0OSBQTSBuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVs
Lm9yZyB3cm90ZToNCj4gQ2FuIHRoaXMgb3ZlcndyaXRlIGEgZ29vZCBzYXZlZCBzdGF0ZSBpZiB0
aGUgZW5kcG9pbnQgaGFzIGFscmVhZHkgcmVzZXQNCj4gYnkgaXRzZWxmIGJlZm9yZSByZW1vdmUo
KSBydW5zPw0KPg0KPiBtdGtfcGNpX2xpbmtfY2hlY2soKSBvbmx5IHJlYWRzIHRoZSBWZW5kb3Ig
SUQgdGhyb3VnaA0KPiBwY2lfZGV2aWNlX2lzX3ByZXNlbnQoKS4gSWYgdGhlIG1vZGVtIHdlbnQg
dGhyb3VnaCBhIHdhdGNoZG9nIG9yIFBNSUMNCj4gcmVzZXQgd2hpbGUgYm91bmQgYW5kIHRoZSBs
aW5rIHN0YXllZCB1cCBiZWxvdyBhIG5vbi1ob3RwbHVnIHBvcnQsIGl0DQo+IHN0aWxsIGFuc3dl
cnMgY29uZmlnIHJlYWRzLCBidXQgd2l0aCBCQVIwLi5CQVI1IGFuZCBQQ0lfQ09NTUFORCBiYWNr
DQo+IGF0IHRoZWlyIHBvd2VyLW9uIHplcm9lcy4NCj4NCj4gcGNpX3NhdmVfc3RhdGUoKSB0aGVu
IHJlcGxhY2VzIHBkZXYtPnNhdmVkX2NvbmZpZ19zcGFjZSwgd2hpY2ggc3RpbGwNCj4gaG9sZHMg
dGhlIEJBUnMgYXNzaWduZWQgYXQgZW51bWVyYXRpb24sIHdpdGggdGhvc2UgemVyb2VzLiBBZnRl
ciB0aGUNCj4gcmVzZXQsIG10a19wY2lfcmVzZXRfc2VlbigpIGZpbmRzIFBDSV9DT01NQU5EX01F
TU9SWSBjbGVhciBvbiB0aGUNCj4gZmlyc3QgcG9sbCwgc2luY2UgaXQgd2FzIG5ldmVyIHNldCBh
Z2FpbiwgYW5kIHBjaV9yZXN0b3JlX3N0YXRlKCkNCj4gd3JpdGVzIHRoZSB6ZXJvZWQgQkFScyBi
YWNrLiBPbiB0aGUgZG9vcmJlbGwgcGF0aCB0aGUgTUhDQ0lGIHdyaXRlDQo+IHRocm91Z2ggQkFS
Mi8zIGRvZXMgbm90IGV2ZW4gcmVhY2ggdGhlIGRldmljZSwgYXMgbWVtb3J5IGRlY29kaW5nIGlz
DQo+IG9mZiwgeWV0IHRoZSByZXN0b3JlIHN0aWxsIHJ1bnMuDQo+DQo+IE9uIHRoZSBuZXh0IGJp
bmQgcGNpbV9lbmFibGVfZGV2aWNlKCkgb25seSBzZXRzIFBDSV9DT01NQU5EX01FTU9SWTsgaXQN
Cj4gZG9lcyBub3QgcHJvZ3JhbSB0aGUgQkFSIHJlZ2lzdGVycyBmcm9tIHBkZXYtPnJlc291cmNl
W10uIFRoZSBuZXcNCj4gZHJpdmVyIG1hcHMgdGhlIGFzc2lnbmVkIGFkZHJlc3NlcyB3aGlsZSB0
aGUgZGV2aWNlIGRlY29kZXMgbm9uZSBvZg0KPiB0aGVtLCBhbmQgaXQgc3RheXMgdW5yZWFjaGFi
bGUgdW50aWwgYSByZW1vdmUgYW5kIHJlc2NhbiBvciBhIHJlYm9vdC4NCj4NCj4gbXRrX3BjaV9y
ZXNldF9zZWVuKCkgYWxyZWFkeSB0cmVhdHMgYSBjbGVhciBQQ0lfQ09NTUFORF9NRU1PUlkgYXMg
dGhlDQo+IHNpZ24gb2YgcG93ZXItb24gZGVmYXVsdHMuIFNob3VsZCBwY2lfc2F2ZV9zdGF0ZSgp
IGJlIHNraXBwZWQgd2hlbiBpdA0KPiByZXR1cm5zIHRydWUgaGVyZSwgc28gdGhlIGNvcHkgc2F2
ZWQgd2hpbGUgdGhlIGRldmljZSB3YXMgY29uZmlndXJlZA0KPiBpcyBrZXB0Pw0KDQpUcnVlLg0K
DQpCdXQgdGhlIHByYWN0aWNhbCByaXNrIGlzIGxvdzogaXQgbmVlZHMgdGhlIGVuZHBvaW50IHRv
IGJlIHJlc2V0IHdoaWxlDQp0aGUgZHJpdmVyIGlzIGJvdW5kLCB3aGljaCB0aGlzIHNlcmllcyBu
ZWl0aGVyIGRldGVjdHMgbm9yIHJlY292ZXJzDQpmcm9tLiBBVCBhbmQgTUJJTSBoYXZlIGFscmVh
ZHkgc3RvcHBlZCB3b3JraW5nIGF0IHRoYXQgcG9pbnQsIGJlZm9yZQ0KcmVtb3ZlKCkgcnVucy4g
V2hhdCBpcyBsb3N0IGlzIHRoZSByZWNvdmVyeSBieSBhIHJlYmluZDogdGhlIGRldmljZSB0aGVu
DQpuZWVkcyBhIHJlbW92ZSBhbmQgcmVzY2FuLiBUaGUgaG9zdCBpcyBub3QgYWZmZWN0ZWQuDQoN
ClRoZSByZXNldCByZWNvdmVyeSBzdXBwb3J0IGluIHRoZSBmb2xsb3ctdXAgc2VyaWVzIGhhbmRs
ZXMgYSByZXNldCB0aGF0DQphcnJpdmVzIHdoaWxlIHRoZSBkcml2ZXIgaXMgYm91bmQsIGFuZCBp
dHMgcmVtb3ZlKCkgYWxyZWFkeSBza2lwcw0KcGNpX3NhdmVfc3RhdGUoKSBvbmNlIE1lbW9yeSBT
cGFjZSBFbmFibGUgcmVhZHMgY2xlYXIsIHdoaWNoIGlzIHRoZQ0KY2hlY2sgeW91IHN1Z2dlc3Qu
IEkgY2FuIGZpeCBpdCB0aGVyZS4NCg0KPiBJcyBhIHNldHRsZSBkZWxheSBtaXNzaW5nIGJldHdl
ZW4gdGhlIGxpbmsgY29taW5nIGJhY2sgdXAgYW5kIHRoZSBmaXJzdA0KPiBjb25maWcgcmVxdWVz
dCBoZXJlPw0KPg0KPiBBZnRlciBNUlNULl9SU1Qgb3IgdGhlIERFVl9FVlRfSDJEX0RFVklDRV9S
RVNFVCBkb29yYmVsbCwgdGhpcyBsb29wDQo+IHBvbGxzIFBDSV9DT01NQU5EIGV2ZXJ5IDIwIG1z
IHRocm91Z2ggbXRrX3BjaV9yZXNldF9zZWVuKCkuIFRoZQ0KPiBwY2lfcmVzdG9yZV9zdGF0ZSgp
IGJlbG93IHJ1bnMgb24gdGhlIGZpcnN0IHJlYWQgdGhhdCBzaG93cw0KPiBQQ0lfQ09NTUFORF9N
RU1PUlkgY2xlYXIuDQo+DQo+IFBDSWUgQmFzZSBTcGVjIDYuNi4xIHJlcXVpcmVzIHNvZnR3YXJl
IHRvIHdhaXQgYmVmb3JlIGl0IHNlbmRzIGEgY29uZmlnDQo+IHJlcXVlc3QgdG8gdGhlIGRldmlj
ZS4gVGhlIHdhaXQgaXMgYXQgbGVhc3QgMTAwIG1zLCBvciB0aGUgZGV2aWNlJ3MNCj4gZDNjb2xk
X2RlbGF5LCBhZnRlciBhIENvbnZlbnRpb25hbCBSZXNldCwgb3IgYWZ0ZXIgbGluayB0cmFpbmlu
Zw0KPiBjb21wbGV0ZXMgb24gcG9ydHMgZmFzdGVyIHRoYW4gNSBHVC9zLiBUaGUgUENJIGNvcmUg
ZG9lcyB0aGlzIGJlZm9yZSBpdA0KPiBzdGFydHMgcG9sbGluZzoNCj4NCj4gZHJpdmVycy9wY2kv
cGNpLmM6cGNpX2JyaWRnZV93YWl0X2Zvcl9zZWNvbmRhcnlfYnVzKCkgew0KPiAgICAgLi4uDQo+
IAlpZiAoIXBjaWVfd2FpdF9mb3JfbGlua19kZWxheShkZXYsIHRydWUsIGRlbGF5KSkgew0KPiAJ
CS8qIERpZCBub3QgdHJhaW4sIG5vIG5lZWQgdG8gd2FpdCBhbnkgZnVydGhlciAqLw0KPiAgICAg
Li4uDQo+IAlyZXR1cm4gcGNpX2Rldl93YWl0KGNoaWxkLCByZXNldF90eXBlLA0KPiAJCQkgICAg
UENJRV9SRVNFVF9SRUFEWV9QT0xMX01TIC0gZGVsYXkpOw0KPiB9DQo+DQo+IFRoYXQgZnVuY3Rp
b24gaXMgbm90IGV4cG9ydGVkLCBhbmQgdGhpcyBwYXRoIGhhcyBubyBlcXVpdmFsZW50IGRlbGF5
LiBPbg0KPiB0aGUgZG9vcmJlbGwgcGF0aCB0aGUgZmlybXdhcmUgcmVzZXRzIHRoZSBlbmRwb2lu
dCBhc3luY2hyb25vdXNseSwgc28gYQ0KPiAyMCBtcyBwb2xsIGNhbiBsYW5kIHdlbGwgaW5zaWRl
IHRoYXQgd2luZG93Lg0KPg0KPiBDb3VsZCB0aGlzIGNhdXNlIGNvbXBsZXRpb24gdGltZW91dHMs
IHdoaWNoIHNvbWUgcm9vdCBjb21wbGV4ZXMgcmVwb3J0DQo+IGFzIEFFUiBlcnJvcnM/IENvdWxk
IHBjaV9yZXN0b3JlX3N0YXRlKCkgYWxzbyB3cml0ZSB0aGUgQkFScywgdGhlIFBDSWUNCj4gY2Fw
YWJpbGl0eSAoQVNQTS9MMVNTKSwgTVNJLVggY29udHJvbCBhbmQgdGhlIEFFUi9BQ1MgcmVnaXN0
ZXJzIGludG8gYQ0KPiBmdW5jdGlvbiB0aGF0IGlzIG5vdCB5ZXQgcmVxdWlyZWQgdG8gYWNjZXB0
IHRoZW0/IElmIHNvLCB0aGUgbmV4dCBkcml2ZXINCj4gdG8gYmluZCB3b3VsZCBmaW5kIHVucHJv
Z3JhbW1lZCBCQVJzLg0KDQpGYWxzZS4NCg0KQ29uZmlnIHJlYWRzIGFyZSBhbGwgdGhpcyBjb2Rl
IHNlbmRzIHVudGlsIHRoZSByZXNldCBoYXMgc2hvd24sIG9uZQ0KZXZlcnkgMjAgbXMsIGFuZCB0
aGUgcmVhZCBpcyBpdHNlbGYgdGhlIHJlYWRpbmVzcyB0ZXN0LiBBIHJlYWQgdGhhdA0KZmFpbHMg
b3IgcmV0dXJucyBhbGwtb25lcywgd2hpY2ggaXMgaG93IGEgbGluayB0aGF0IGlzIHN0aWxsIHRy
YWluaW5nIG9yDQphIGRldmljZSBhbnN3ZXJpbmcgd2l0aCBSUlMgcmVhZHMsIGlzIG5vdCB0YWtl
biBhcyB0aGUgcmVzZXQuDQoNClRoZSBoYXJkd2FyZSB0ZWFtIGNvbmZpcm1zIHRoYXQgdGhlIHJl
c2V0IHJldHVybnMgdGhlIGNvbmZpZyBzcGFjZSB0bw0KaXRzIGRlZmF1bHRzIGFuZCB0aGF0IHRo
ZSBkZXZpY2UgdGhlbiBhbnN3ZXJzIGNvbmZpZyByZXF1ZXN0cy4gQQ0KY29tcGxldGVkIHJlYWQg
b2YgUENJX0NPTU1BTkQgd2l0aCBNZW1vcnkgU3BhY2UgRW5hYmxlIGNsZWFyIGlzDQp0aGVyZWZv
cmUgdGhlIHNpZ24gdGhhdCB0aGUgcmVzZXQgaXMgZG9uZSwgYW5kIHBjaV9yZXN0b3JlX3N0YXRl
KCkgcnVucw0Kb25seSBhZnRlciBpdDogbm90aGluZyBpcyB3cml0dGVuIHRvIGEgZnVuY3Rpb24g
dGhhdCBoYXMgbm90IGFuc3dlcmVkLg0KcGNpX2Rldl93YWl0KCkgZGVjaWRlcyByZWFkaW5lc3Mg
YnkgYSBjb25maWcgcmVhZCBpbiB0aGUgc2FtZSB3YXkuDQoNCkFuIGVhcmx5IHJlYWQgY2FuIHRp
bWUgb3V0LCBhbmQgYSByb290IGNvbXBsZXggbWF5IHJlcG9ydCB0aGF0IHRocm91Z2gNCkFFUi4g
VGhhdCBkb2VzIG5vdCBjaGFuZ2Ugd2hhdCBpcyByZXN0b3JlZDogdGhlIHJlYWQgcmV0dXJucyBh
bGwtb25lcw0KYW5kIGlzIHJlcGVhdGVkIDIwIG1zIGxhdGVyLiBPbiB0aGUgZG9vcmJlbGwgcGF0
aCB0aGUgaG9zdCBkb2VzIG5vdCBrbm93DQp3aGVuIHRoZSByZXNldCBoYXBwZW5zLCBzbyB0aGVy
ZSBpcyBubyBwb2ludCB0byB0aW1lIGEgZGVsYXkgZnJvbS4NCg0KPiBPbiB0aGUgZG9vcmJlbGwg
cGF0aCwgd2hhdCBoYXBwZW5zIGlmIHRoZSBmaXJtd2FyZSBhY2NlcHRzDQo+IERFVl9FVlRfSDJE
X0RFVklDRV9SRVNFVCBidXQgcmVzZXRzIHRoZSBlbmRwb2ludCBhZnRlciB0aGlzIHdpbmRvdyBo
YXMNCj4gcGFzc2VkPw0KPg0KPiBtdGtfcGNpX3NlbmRfZXh0X2V2dCgpIG9ubHkgcmluZ3MgYSBk
b29yYmVsbCwgYW5kIHRoZSBmaXJtd2FyZSBkZWNpZGVzDQo+IHdoZW4gdGhlIGVuZHBvaW50IHJl
c2V0cy4gVW50aWwgaXQgZG9lcywgY29uZmlnIHJlYWRzIHN1Y2NlZWQgd2l0aA0KPiBQQ0lfQ09N
TUFORF9NRU1PUlkgc3RpbGwgc2V0LiBtdGtfcGNpX3Jlc2V0X3BlbmRpbmcoKSB0aGVyZWZvcmUg
cmV0dXJucw0KPiBmYWxzZSwgYW5kIHRoZSB3YWl0IGlzIGJvdW5kZWQgYnkgTVRLX01IQ0NJRl9S
RVNFVF9QT0xMUyAqIDIwIG1zLCBhYm91dA0KPiAzIHMuDQo+DQo+IElmIHRoZSByZXNldCBsYW5k
cyBsYXRlciB0aGFuIHRoYXQsIHJlbW92ZSgpIGxvZ3MgdGhlIHdhcm5pbmcgYWJvdmUgYW5kDQo+
IHJldHVybnMuIFRoZSBwZW5kaW5nIHJlc2V0IGlzIG5vdCBjYW5jZWxsZWQuIE5vdGhpbmcgcmVz
dG9yZXMgY29uZmlnDQo+IHNwYWNlIHdoZW4gaXQgbGFuZHMsIHNvIHRoZSBlbmRwb2ludCBnb2Vz
IGJhY2sgdG8gcG93ZXItb24gZGVmYXVsdHMgYnkNCj4gaXRzZWxmOiBCQVJzIGNsZWFyZWQsIE1l
bW9yeSBTcGFjZSBFbmFibGUgY2xlYXJlZCwgTVNJLVggZGlzYWJsZWQuDQo+DQo+IElmIHRoZSBk
cml2ZXIgd2FzIGJvdW5kIGFnYWluIGluIHRoZSBtZWFudGltZSwgZm9yIGV4YW1wbGUgb24gYSBt
b2R1bGUNCj4gcmVsb2FkLCB3b3VsZG4ndCB0aGUgbGF0ZSByZXNldCBhbHNvIHdpcGUgdGhlIEFU
UiB3aW5kb3dzLCB0aGUNCj4gZm9yY2UtYWN0aXZlIGhvbGQgYW5kIHRoZSBJTUFTSyBzZXR0aW5n
cyB0aGF0IHRoZSBuZXcgcHJvYmUganVzdA0KPiBwcm9ncmFtbWVkPyBCZWxvdyBhIG5vbi1ob3Rw
bHVnIHBvcnQsIG5vdGhpbmcgcmVjb3ZlcnMgdGhlIGRldmljZSB1bnRpbA0KPiB0aGUgZHJpdmVy
IGlzIGJvdW5kIGFnYWluLg0KDQpUcnVlLg0KDQpCdXQgdGhlIHByYWN0aWNhbCByaXNrIGlzIGxv
dy4gVGhlIGRvb3JiZWxsIGlzIG9ubHkgdGhlIGZhbGxiYWNrLCBmb3IgYQ0KcGxhdGZvcm0gd2l0
aG91dCBNUlNULl9SU1Qgb3Igb25lIHdoZXJlIGl0IGZhaWxzLiBUaGUgaGFyZHdhcmUgdGVhbQ0K
Y29uZmlybXMgdGhhdCBpbiB0aGUgbm9ybWFsIGNhc2UgdGhlIHJlc2V0IGlzIGNvbXBsZXRlIHdp
dGhpbiAyIHMgb2YgdGhlDQpkb29yYmVsbCwgY29uZmlnIHNwYWNlIGluY2x1ZGVkLCBhbmQgdGhp
cyBjb2RlIHdhaXRzIHVwIHRvIDMgcy4NCg0KQSBsYXRlciByZXNldCBpcyB0aGUgZXhjZXB0aW9u
LCBzdWNoIGFzIGEgbW9kZW0gd2hvc2UgZmlybXdhcmUgaGFzDQpzdG9wcGVkIHJlc3BvbmRpbmc6
IGl0IHJlc3RhcnRzIGJ5IGl0c2VsZiwgd2hpY2ggY2FuIHRha2UgbXVjaCBsb25nZXINCnRoYW4g
dGhpcyB3aW5kb3cuIHJlbW92ZSgpIHRoZW4gd2FybnMgdGhhdCBjb25maWcgc3BhY2Ugd2FzIG5v
dA0KcmVzdG9yZWQsIGFuZCB0aGUgZGV2aWNlIG5lZWRzIGEgcmVtb3ZlIGFuZCByZXNjYW4uIFRo
ZSBob3N0IGlzIG5vdA0KYWZmZWN0ZWQuDQoNCklmIHRoZSBkcml2ZXIgaGFzIGJlZW4gYm91bmQg
YWdhaW4gYnkgdGhlbiwgdGhlIHJlc2V0IHJlY292ZXJ5IHN1cHBvcnQNCmluIHRoZSBmb2xsb3ct
dXAgc2VyaWVzIGhhbmRsZXMgdGhlIHJlc2V0LiBJIHdvdWxkIHJhdGhlciBub3QgZXh0ZW5kIHRo
ZQ0Kd2FpdDogaXQgd291bGQgaG9sZCB1cCByZW1vdmUoKSBhbmQgYSBrZXhlYyByZWJvb3Qgb2Yg
dGhlIHdob2xlIGhvc3QgZm9yDQptdWNoIGxvbmdlciwgYmVjYXVzZSBvZiBhIHJhcmUgZmF1bHQg
aW4gb25lIGRldmljZS4NCg0KVGhhbmtzLA0KSmFjaw==

