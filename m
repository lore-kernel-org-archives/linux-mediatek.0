Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B99B606A683
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 08:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eE/DojcZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1xwgZtqRs9m+BOw3F+fgvhPK6lLbzITPFTE/Bs/o10s=; b=eE/DojcZgAhVyoBdpQSPbw4vKA
	dGkGlfivnxN/y1aMfPoP4IM+i9REJvHNj3IuwMsEnXow7bf3vv0sVvy+vk3gOIxGAI1xCl4XFgfmw
	zufsGiRR/Re64YiP7SuAEStBuzXaubMfBEVibU/yb7VVjuS8e4JUAnci3/qz5ZfjWt/IbCHo5705h
	eWMLW1VKzs5qzd7dU4bbDbPc4ehD1ynDDSK+c/RKoNHUSqmCklX+I4vMkyhG7QbCTUteaKP6bUbkf
	9Dntbw8Lk6ZJx1PCST0Cbq6SQ4Ez95MWyV3PQAZO4MXTSS6rmP3djc08UqpG86Jo62YhH08WF57+m
	EboSgbpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwKy-00000003g92-392y;
	Mon, 30 Nov 2026 08:02:12 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef21.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwKv-00000003g7Q-1NIN;
	Mon, 30 Nov 2026 08:02:11 +0000
X-UUID: 5399bebcec9411f1b2470fb4f881575f-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:f6e557b2-f2a2-4bd5-a383-8e5ff2a693fa,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:197eb725-20ba-402f-956e-d53cbd0833b3,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5399bebcec9411f1b2470fb4f881575f-20261130
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 524029198; Mon, 30 Nov 2026 16:02:02 +0800
X-UUID: 4f8b5ad8ec9411f1907ca11d1ee29896-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:93ba3a0f-819c-488c-be3d-b1729e5c65f1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:ecb395d8-526f-4472-8b47-b2f1c5118699,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4f8b5ad8ec9411f1907ca11d1ee29896-20261130
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 658368001; Mon, 30 Nov 2026 16:01:55 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Mon, 30 Nov 2026 16:01:53 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:01:53 +0800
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
Subject: Re: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdgKEPvTnQWGcnQ0u6BBS1DUBWbA==
Date: Mon, 30 Nov 2026 08:01:53 +0000
Message-ID: <4cd612a5ec1b4cb1a56184797f0fbcc1@compal.com>
References: <20261125-t9xx_driver_v1-v13-3-92d9be5fb51e@compal.com>,<179593796434.3146.14992460300155341559@kernel.org>
In-Reply-To: <179593796434.3146.14992460300155341559@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-as-result: No-10--18.327800-8.000000
x-tmase-matchedrid: VzWbzwVZbiMuv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wKaQZgzvMO2wgyeroDP4V8LPOditvCgkRONdSExv6VPE5WAIXEVYFIFpjc
	SxoT2j0JquddKrBg8avuOTumROp9ytpnBqQhaVk9sBBK+dj8Axb6JFLmgip31mtG3YKrbuYTi9H
	T6D+1p8YXnlizSj8lsB8319zW9MLOMoy+mylJsXQqidEWyd2292csKV1BjjcpkC87hBskso3LF2
	VaOJmfSlBTNygpk1+HJRn4GVcUE3CIer1MNh6eCsZIjJc0QK/Y7GoGr6+PiiXzYDyH36bnPyN/9
	xESzQGPqWTuGiOCQcPi0FMzy3AJ6kk4O3vUa1X4XS7bM7P8iGLVMRAgt1dnszlzdPgwPz4TBQLH
	KxR/bpxDIgHX1xVotJIk9iqtio0+ln4u7V0HdkLAdecdWQCzFvZc1RlmploCNYN8w7dbL+Q+CPt
	kLZ6dFoli4ZoiOHT/uW6lJEClulnxICyjuOwjnizfBJLTC23Ah4WWPHpPFyuZthPndzMLcjzi6f
	3SsF0NPt9L69SGjTps/x/hisyhaftwZ3X11IV0=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--18.327800-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-snts-smtp: 787E159D5FABE221FDA524E0398EC20BBF5EC839F994EB280FF38D274C30DD532000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000209_812839_F3F74192 
X-CRM114-Status: GOOD (  23.69  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IFRoZSBjb21tZW50cyBpbiBtdGtfY2xkbWFfaHdf
cmVjb3ZlcnkoKSBhbmQgbXRrX2NsZG1hX2Rydl9pbml0KCkgc2F5IHRoZQ0KPiBkZXZpY2UgY2Fu
IHN3aXRjaCB0aGUgQ0xETUEgYmxvY2sncyBwb3dlciBkb21haW4gb2ZmIGJ5IGl0c2VsZi4gSXMN
Cj4gYW55dGhpbmcgaG9sZGluZyB0aGUgZG9tYWluIG9uIGZvciB0aGlzIHNlcXVlbmNlPw0KPg0K
PiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpDQo+ICAgICBtdGtfY2xkbWFfZ2V0X3R4X3N0YXJ0X2Fk
ZHIoKSAgICAgIDwtIHJlYWRzIGEgbm9uLXplcm8gYWRkcmVzcw0KPiAgICAgW2RldmljZSBnYXRl
cyB0aGUgcG93ZXIgZG9tYWluIGhlcmVdDQo+ICAgICBtdGtfY2xkbWFfcmVzdW1lX3F1ZXVlKCkg
LyBtdGtfY2xkbWFfc3RhcnRfcXVldWUoKSAgIDwtIHdyaXRlIGxvc3QNCj4NCj4gcmVhcm1fbG9j
ayBhbmQgcmluZ19sb2NrIG9ubHkgc2VyaWFsaXplIHRoZSBob3N0IHNpZGUuIEFzIGZhciBhcyBJ
IGNhbg0KPiB0ZWxsLCBub3RoaW5nIHN0b3BzIHRoZSBkZXZpY2UgZnJvbSBnYXRpbmcgdGhlIGRv
bWFpbiBiZXR3ZWVuIHRoZSBhZGRyZXNzDQo+IGNoZWNrIGFuZCB0aGUgZG9vcmJlbGwgd3JpdGUu
DQo+DQo+IElmIHRoZSB3cml0ZSBpcyBsb3N0LCB0aGUgZGVzY3JpcHRvciBzdGF5cyBhdCBIV089
MSwgbm8gWEZFUl9ET05FIGNvbWVzDQo+IGluIGFuZCB0eF9kb25lX3dvcmsgbmV2ZXIgcnVucy4g
VGhlIHF1ZXVlIHRoZW4gc2VlbXMgdG8gc3RheSBzdHVjayB1bnRpbA0KPiBhIGxhdGVyIFRYIHN1
Ym1pc3Npb24gcmVhZHMgdGhlIHplcm8gc3RhcnQgYWRkcmVzcyBhbmQgcmVjb3ZlcnMuIEluIGEN
Cj4gcmVxdWVzdC9yZXNwb25zZSBjb250cm9sIGV4Y2hhbmdlIHRoYXQgaXMgd2FpdGluZyBmb3Ig
dGhlIHJlcGx5IHRvIHRoZQ0KPiBzdHVjayBtZXNzYWdlLCB0aGF0IGxhdGVyIHN1Ym1pc3Npb24g
bWF5IG5ldmVyIGhhcHBlbi4NCj4NCj4gVGhlIHNhbWUgYXBwbGllcyBpZiB0aGUgZG9tYWluIGlz
IHN0aWxsIG9mZiB3aGVuIG10a19jbGRtYV9od19yZWNvdmVyeSgpDQo+IHJ1bnMuIFRoZSByZWdp
c3RlciByZXdyaXRlcyBpbiBtdGtfY2xkbWFfcmVhcm1fcXVldWVzKCkgd291bGQgYmUgbG9zdCBh
bmQNCj4gdGhlIHJlYWQtYmFjayB3b3VsZCBiZSB6ZXJvLiBUaGUgVFggdGhlbiBmYWlscyB3aXRo
IC1FSU8gYW5kIGdldHMgZmx1c2hlZCwNCj4gYW5kIHRoZSBkZXZpY2UgaXMgbmV2ZXIgd29rZW4u
DQo+DQo+IEkgY291bGRuJ3QgZmluZCBhIGRldmljZSBzbGVlcCBsb2NrLCBhIHdha2UgaGFuZHNo
YWtlIG9yIGFueSBwbV9ydW50aW1lDQo+IHVzZSBpbiB0aGUgdDl4eCB0cmVlLCBpbmNsdWRpbmcg
aW4gdGhlIGxhdGVyIHBhdGNoZXMgb2YgdGhlIHNlcmllcy4gRm9yDQo+IGNvbXBhcmlzb24sIHRo
ZSB0N3h4IENMRE1BIHNlbmQgcGF0aCBjYWxscyB0N3h4X3BjaV9kaXNhYmxlX3NsZWVwKCkgYW5k
DQo+IHdhaXRzIGZvciB0N3h4X3BjaV9zbGVlcF9kaXNhYmxlX2NvbXBsZXRlKCkgYmVmb3JlIGl0
IHRvdWNoZXMgQ0xETUENCj4gcmVnaXN0ZXJzLiBEb2VzIHRoaXMgZHJpdmVyIG5lZWQgYSBzaW1p
bGFyIGhhbmRzaGFrZT8NCg0KV2lsbCBmaXggaW4gdjE0OiBwcm9iZSBob2xkcyB0aGUgZGV2aWNl
J3MgbG93LXBvd2VyIHN0YXRlIG9mZiwgd2l0aCB0aGUNCnNhbWUgRElTQUJMRV9BU1BNX0xPV1BX
UiB3cml0ZSB0N3h4IGRvZXMgaW4gdDd4eF9wY2lfcG1faW5pdCgpLCB3YWl0cw0KZm9yIHRoZSBk
ZXZpY2UgdG8gcmVwb3J0IGl0cyByZXNvdXJjZXMgYWN0aXZlLCBhbmQgdGhpcyBzZXJpZXMgbmV2
ZXINCnJlbGVhc2VzIGl0LCBzbyB0aGUgYmxvY2sgaXMgbm90IGdhdGVkIHdoaWxlIHRoZSBkcml2
ZXIgaXMgYm91bmQuICBUaGUNCmNvbW1lbnRzIGluIG10a19jbGRtYV9od19yZWNvdmVyeSgpIGFu
ZCBtdGtfY2xkbWFfZHJ2X2luaXQoKSBhcmUNCnJld29yZGVkIHRvIG1hdGNoLg0KDQo+IFRoaXMg
aXNuJ3QgYSBidWcsIGJ1dCB0aGUgY29tbWl0IG1lc3NhZ2UgZG9lc24ndCBtZW50aW9uIHRoYXQg
dGhlc2Ugd3JpdGVzDQo+IHR1cm4gSUxMRUdBTF9NRU1PUllfQ0hFQ0sgb2ZmIGZvciBib3RoIFRY
IGFuZCBSWC4gV2l0aCB0aGUgY2hlY2sgb2ZmLCB0aGUNCj4gZW5naW5lIG5vIGxvbmdlciBmbGFn
cyBhIHplcm8gR1BEL0JEL2RhdGEgcG9pbnRlci4NCj4NCj4gVGhlIGNvbW1pdCBtZXNzYWdlIGFs
c28gZG9lc24ndCBtZW50aW9uIHRoYXQgYW55IFRYIGtpY2sgY2FuDQo+IHJlLWluaXRpYWxpemUg
dGhlIHdob2xlIGluc3RhbmNlOg0KPg0KPiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpDQo+ICAgICBp
ZiAodW5saWtlbHkoIXZhbCkpDQo+ICAgICAgICAgbXRrX2NsZG1hX2h3X3JlY292ZXJ5KCkNCj4g
ICAgICAgICAgICAgbXRrX2NsZG1hX3JlYXJtX3F1ZXVlcygpDQo+ICAgICAgICAgICAgICAgICBt
dGtfY2xkbWFfZHJ2X2luaXQoKQ0KPiAgICAgICAgICAgICAgICAgcmVwcm9ncmFtcyBldmVyeSBw
dWJsaXNoZWQgVFggcXVldWUNCj4gICAgICAgICAgICAgICAgIHNldHMgbmVlZF9yZXN0YXJ0IG9u
IGV2ZXJ5IFJYIHF1ZXVlDQo+DQo+IFRoZSBvbmx5IHJlc2V0IGJlaGF2aW91ciB0aGUgY2hhbmdl
bG9nIGRlc2NyaWJlcyBpcyB0aGUgZXNjYWxhdGlvbiB3aGVuIGENCj4gcXVldWUgc3RvcCB0aW1l
cyBvdXQ6DQo+DQo+ICAgQSBxdWV1ZSB0aGF0IGRvZXMgbm90IHN0b3Agd2l0aGluIHRoZSBwb2xs
IGVzY2FsYXRlcyB0byBhIHJlc2V0IG9mDQo+ICAgaXRzIENMRE1BIGluc3RhbmNlLCB3aGljaCBh
bHNvIGN1dHMgdGhlIGluc3RhbmNlJ3Mgb3RoZXIgcXVldWVzLg0KPg0KPiBDb3VsZCBib3RoIG9m
IHRoZXNlIGNoYW5nZXMgYmUgZGVzY3JpYmVkIGluIHRoZSBjb21taXQgbWVzc2FnZT8gTm9uZSBv
Zg0KPiB0aGUgbGF0ZXIgcGF0Y2hlcyBpbiB0aGUgc2VyaWVzIGRlc2NyaWJlIHRoZW0gZWl0aGVy
Lg0KDQpXaWxsIGZpeCBpbiB2MTQ6IHRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoYXQgbXRrX2Ns
ZG1hX2Rydl9pbml0KCkgdHVybnMNCnRoZSBpbGxlZ2FsIG1lbW9yeSBjaGVjayBvZmYgZm9yIFRY
IGFuZCBSWCwgYW5kIHRoYXQgdGhlIGNoZWNrIG9ubHkNCmZsYWdzIGEgemVybyBHUEQsIEJEIG9y
IGRhdGEgcG9pbnRlciB0aHJvdWdoIGFuIEwzIGludGVycnVwdCB0aGUgZHJpdmVyDQpkb2VzIG5v
dCBzZXJ2aWNlLiAgSXQgYWxzbyBkZXNjcmliZXMgdGhlIHNlY29uZCB3YXkgaW50byB0aGUgcmUt
YXJtOiBhDQpUWCBzdWJtaXNzaW9uIHRoYXQgcmVhZHMgYSB6ZXJvIHN0YXJ0IGFkZHJlc3MgcmV3
cml0ZXMgdGhlIGNvbmZpZ3VyYXRpb24NCmFuZCByZS1hcm1zIGV2ZXJ5IG9wZW4gcXVldWUgb2Yg
dGhlIGluc3RhbmNlLCBsaWtlIHRoZSByZXNldCBhZnRlciBhDQpzdG9wIHRpbWVvdXQuDQoNClRo
YW5rcywNCkphY2sNCi0tDQpwdy1ib3Q6IGNy

