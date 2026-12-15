Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0EA606A336
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 08:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LxjEja79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W/jnq7VTAaa3vxcPSZ2wO9A7XwnmsMpiSNMEi8/Sa58=; b=LxjEja79iezUewl5Piz/FXKy7I
	EsCJUHK9PFNC8Sjohv6/6AiAk8V+ud1t9coFU/RTniNZSJLIsPDOjpCSMfB0puw+zFF1uPPPtYoY/
	uIN2JcEsfRZr2rQOEZwnSKoPKEF92NwgZMS6dMIoU5q1yGwmBvjD6zdr7QK32z/QBDGiw+XtJXe5H
	IqUaPOIFur6kJwKSAbXKHehzf6y3E+l39eBLqC6DEQxUYUbKGAciTQvt1JoPIm/gmDz+LYKGNeVvN
	IswPMZwASInFNWG1dsfFwHav2HxvsBUhktaOdq3F00qntyuXpf+14W8EZn6UfRO8oXBz/Blb/D3C7
	4W2x4MhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNfX-00000009sF6-0iyk;
	Tue, 15 Dec 2026 08:13:55 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef22.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNfT-00000009sE6-3NeL;
	Tue, 15 Dec 2026 08:13:53 +0000
X-UUID: 72a055c4f85f11f1a87c2323a98e90a4-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:0397e31d-3f85-4afa-bce4-8079d98649b0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:569b58d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 72a055c4f85f11f1a87c2323a98e90a4-20261215
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1415093423; Tue, 15 Dec 2026 16:13:45 +0800
X-UUID: 6e9102f8f85f11f1ac5ad32317dbfffb-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:53a0ab52-078a-4550-9936-e58fde415310,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:2d9b58d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6e9102f8f85f11f1ac5ad32317dbfffb-20261215
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 1115852881; Tue, 15 Dec 2026 16:13:38 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:13:37 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:13:37 +0800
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
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Topic: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Index: AQHdjGwvZkMS89o/KE6VWmPy/nV8CA==
Date: Tue, 15 Dec 2026 08:13:37 +0000
Message-ID: <c7a682708e84440da32ba5144f5351d3@compal.com>
References: <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com>,<179716256474.3136.17620304443646719660@kernel.org>
In-Reply-To: <179716256474.3136.17620304443646719660@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10--30.268100-8.000000
x-tmase-matchedrid: xOmkFxUSbL8uv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgKF
	pf1LqO8KkyzJMuTpdeviCKEWLpl9v9KRE65aapCPyFDZkw29GncH/MsNCRnylfgJA4oPKVrrkE1
	7agdZK3msa9F+WbI672maPrKGeY73yQHfJkBBZc2muS2h5T5tPuPBqjds3Z7JyBFcP7Tck4QNaR
	AoALttzopnkeqi1j+1vbV2+Y9NUjg97rExyj0IMXiXIXWXK9StOuQL6sws+DNtZTaJdJFAvF5mf
	d4x9QKzUdn1kTEUa5o35XoKzcVfOFD34UJ1p+WwP1nBIzZcCauexJFd1f8r++VvCN18RUQ02Z86
	8ZgqJNhpoOhf3lGu3OdDeyL3P9bzdyiD76hYoQV+2fuJEfd0lsVmjGjJAAmQK6BPBzoFDR3U0BQ
	6TleeDPsJhAGX5iYAzWXjNmhg3EKLgPgg/1tvkRT9ycEC6+LTuKgGjerL2kgREcmn8sLzKLLG3k
	LE0QDSzvtURLouHz/VzTgENjEotprjKaOVysNvOfEmq6feyfMX6nfwyd2cmu6xG0H9n3ROBv3Bw
	F3sroc=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--30.268100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 8ED8D0E3B3AE9772FD3A2BC03DDA84158354E97BC219AF0ECFE0D4F3B76626C52000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001352_048835_A05AD4D5 
X-CRM114-Status: GOOD (  20.11  )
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
Lm9yZyB3cm90ZToNCj4gQ2FuIGEgUVVFVUVfRVJST1IgdGhhdCBsYXRjaGVkIGJlaGluZCB0aGUg
bWFzayBmaXJlIGFzIHNvb24gYXMgaXQgaXMNCj4gdW5tYXNrZWQgaGVyZT8NCj4NCj4gbXRrX2Ns
ZG1hX2lzcigpIGNsZWFycyB0aGUgcXVldWUncyBRVUVVRV9FUlJPUiBzdGF0dXMgYW5kIGxlYXZl
cyBpdA0KPiBtYXNrZWQuIEl0cyBjb21tZW50IHNheXMgImEgcXVldWUgc3RpbGwgaW4gZXJyb3Ig
d291bGQgcmFpc2UgaXQgYWdhaW4gYXMNCj4gc29vbiBhcyBpdCBpcyB1bm1hc2tlZCIuIFRoZSBx
dWV1ZSBzdGF5cyBpbiBlcnJvciB1bnRpbCB0aGUNCj4gbXRrX2NsZG1hX3N0b3BfcXVldWUoKSBj
YWxsIGluIG10a19jbGRtYV9lcnJfdHhfb25lKCkgcmV0dXJucy4gVGhlIGNvbW1lbnQNCj4gaW4g
bXRrX2NsZG1hX3R4cV9hbGxvYygpIHN0YXRlcyB0aGF0ICJBIG1hc2tlZCBzb3VyY2Ugc3RpbGwg
bGF0Y2hlcyBpdHMNCj4gc3RhdHVzIi4NCj4NCj4gbXRrX2NsZG1hX3R4cV9hbGxvYygpIGNoZWNr
cyBhbmQgY2xlYXJzIHRoYXQgc3RhdHVzIGJlZm9yZSBpdCB1bm1hc2tzLg0KPiBUaGlzIHBhdGgg
ZG9lcyBub3QsIHNvIGFuIGVycm9yIGxhdGNoZWQgZHVyaW5nIHRoZSBzdG9wIHdvdWxkIHJ1bg0K
PiBtdGtfY2xkbWFfZXJyX3R4X29uZSgpIGEgc2Vjb25kIHRpbWUuDQo+DQo+IEJ5IHRoZW4gaXNf
c3RvcHBpbmcgaXMgY2xlYXIgYW5kIHJlYXJtX2xvY2sgaGFzIGJlZW4gZHJvcHBlZC4gVGhlIHRy
Yg0KPiB0aHJlYWQgbWF5IGFscmVhZHkgaGF2ZSBnb25lIHRocm91Z2ggbXRrX2NsZG1hX3N1Ym1p
dF90eCgpIGFuZA0KPiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpIGFuZCByZXN0YXJ0ZWQgdGhlIHF1
ZXVlLg0KPg0KPiBUaGUgc2Vjb25kIHBhc3Mgc3RvcHMgdGhlIHF1ZXVlIGFnYWluLiBtdGtfY2xk
bWFfdHhxX2ZsdXNoKC4uLiwgLUVQSVBFKQ0KPiB0aGVuIGZhaWxzIGV2ZXJ5IG5ldyByZXF1ZXN0
IHN0aWxsIG1hcmtlZCBIV08sIGFsdGhvdWdoIHRoZSBkZXZpY2UNCj4gcmVwb3J0ZWQgbm8gZXJy
b3IgZm9yIHRoZW0uDQo+DQo+IG10a19jbGRtYV9yeHFfcmVzdGFydCgpIGhhcyB0aGUgc2FtZSBw
YXR0ZXJuOg0KPg0KPiAJbXRrX2NsZG1hX3N0YXJ0X3F1ZXVlKGRydl9pbmZvLCBESVJfUlgsIHJ4
cS0+cnhxbm8pOw0KPiAJLyogdGhlIElTUiBsZWZ0IGl0IG1hc2tlZCBpZiBhbiBlcnJvciBpcyB3
aGF0IGFza2VkIGZvciB0aGUgcmVzdGFydCAqLw0KPiAJbXRrX2NsZG1hX3VubWFza19pbnRyKGRy
dl9pbmZvLCBESVJfUlgsIHJ4cS0+cnhxbm8sIFFVRVVFX0VSUk9SKTsNCj4NCj4gVGhlcmUgYSBz
dGFsZSBlcnJvciB3b3VsZCBzZXQgbmVlZF9yZXN0YXJ0LCBhbmQgYSBoZWFsdGh5IHF1ZXVlIHdv
dWxkIGJlDQo+IHN0b3BwZWQgYW5kIHJlc3RhcnRlZC4NCj4NCj4gVGhpcyBkZXBlbmRzIG9uIHRo
ZSBoYXJkd2FyZSBsYXRjaCBiZWhhdmlvciBkZXNjcmliZWQgaW4gdGhlIHBhdGNoJ3Mgb3duDQo+
IGNvbW1lbnRzLiBTaG91bGQgYm90aCBwYXRocyBjbGVhciB0aGUgbGF0Y2hlZCBRVUVVRV9FUlJP
UiBzdGF0dXMgYmVmb3JlDQo+IHVubWFza2luZywgYXMgdGhlIGFsbG9jIHBhdGhzIGRvPw0KDQpG
YWxzZS4NCg0KVGhlIGhhcmR3YXJlIHRlYW0gY29uZmlybXMgdGhhdCBRVUVVRV9FUlJPUiBpcyBh
biBldmVudCwgbm90IGEgbGV2ZWwuDQpUaGUgTDIgYml0IGlzIHJhaXNlZCBmcm9tIHRoZSBMMyBl
cnJvciBzdGF0dXMsIGFuZA0KbXRrX2NsZG1hX2Nscl9pbnRyX3N0YXR1cygpIGNsZWFycyBMMyBm
aXJzdCBhbmQgTDIgbGFzdC4gQWZ0ZXIgdGhhdCB0aGUNCmJpdCBpcyBzZXQgYWdhaW4gb25seSBi
eSBhIG5ldyBlcnJvciwgZXZlbiBpZiB0aGUgcXVldWUgaGFzIG5vdCBiZWVuDQpzdG9wcGVkIHll
dC4NCg0KQSBuZXcgZXJyb3IgY2Fubm90IG9jY3VyIGJlZm9yZSB0aGUgc3RvcCBlaXRoZXI6IHRo
ZSBETUEgZW5naW5lIGhhbHRzDQp3aGVuIGl0IHJlcG9ydHMgUVVFVUVfRVJST1IgYW5kIGZldGNo
ZXMgbm8gbW9yZSBkZXNjcmlwdG9ycy4gU28gbm90aGluZw0KaXMgbGF0Y2hlZCBiZXR3ZWVuIHRo
ZSBjbGVhciBpbiB0aGUgSVNSIGFuZCB0aGUgc3RvcCwgYW5kIHRoZSB1bm1hc2sNCmRvZXMgbm90
IHJlcGxheSB0aGUgZXJyb3IgdGhhdCB3YXMganVzdCBoYW5kbGVkLiBUaGUgc2FtZSBob2xkcyBm
b3INCm10a19jbGRtYV9yeHFfcmVzdGFydCgpLg0KDQpUaGUgSVNSIGNvbW1lbnQgeW91IHF1b3Rl
IGlzIGluYWNjdXJhdGUgb24gdGhpcyBwb2ludDogYSBxdWV1ZSBpbiBlcnJvcg0KZG9lcyBub3Qg
cmFpc2UgdGhlIGJpdCBhZ2FpbiBieSBpdHNlbGYuIFRoZSBjb21tZW50IGluIHRoZSBhbGxvYyBw
YXRoIGlzDQpyaWdodCwgYSBtYXNrZWQgc291cmNlIGRvZXMgbGF0Y2ggYSBuZXcgZXZlbnQsIGJ1
dCB3aGF0IGlzIGNsZWFyZWQgdGhlcmUNCndhcyBsZWZ0IGJ5IHRoZSBwcmV2aW91cyB1c2VyIG9m
IHRoZSBxdWV1ZSBudW1iZXIuDQoNClRoYW5rcywNCkphY2s=

