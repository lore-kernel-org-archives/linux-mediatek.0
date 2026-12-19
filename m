Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0ED606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 01:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NjSjyH0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hXz2lcpLBJ3c/8cFJBTz7X1yf5TgNPPJwx0u4ZdfoxM=; b=NjSjyH0xAJ6gSuXBg6Ai57in63
	8IGZXTO6MmfAkiKdeSVqsYPZPLxX8fq2cmymicUd8Gg21GE5E0rTMP/F2myTeK1QCqivQM1KS4IFd
	ApdgcQqYcZebqloOgIkWgjVGOmg5aS4z8gSYmeikoiLdlWBt/kSHR09LFmkVFB5Pri4hTI0aA2OGf
	1w3pzyFHSVqsHKDLOGF8b8IeX87qFuc6ok+OYlMv43tYBTm6qWctM6Y7paWWtUzMKgBb+/dJf2cz2
	Bjla+AV8D6lGx5EI64OBuo5awB9Dbdvn3010xbq0+lKQ+d51RO+/DXOqhLW0QdSGG8h7MvmM5LEc+
	fRLMKchA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiyD-00000003rgw-0odR;
	Sat, 19 Dec 2026 01:10:45 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef21.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeixm-00000003raf-2h4X;
	Sat, 19 Dec 2026 01:10:21 +0000
X-UUID: ea13523cfb4811f1b2470fb4f881575f-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:69293061-921e-48c2-887a-b56804960864,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:c6932022-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ea13523cfb4811f1b2470fb4f881575f-20261219
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2025832986; Sat, 19 Dec 2026 09:10:00 +0800
X-UUID: e710b188fb4811f1907ca11d1ee29896-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:f01253ff-5037-491c-9ebf-666d8331209a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:529d1e3d-56e5-4e86-b45f-fa67934bb70c,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e710b188fb4811f1907ca11d1ee29896-20261219
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 756477292; Sat, 19 Dec 2026 09:09:55 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 19 Dec 2026 09:09:52 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Sat, 19 Dec 2026 09:09:52 +0800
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
Subject: Re: [PATCH net-next v15 4/6] net: wwan: t9xx: Add control port
Thread-Topic: [PATCH net-next v15 4/6] net: wwan: t9xx: Add control port
Thread-Index: AQHdj1WmW/5uLlNubE25yBDayYnxkA==
Date: Sat, 19 Dec 2026 01:09:52 +0000
Message-ID: <264803d1d46d4a65809caa0117258453@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-4-14d1ca382e75@compal.com>,<CAFEp6-2eotMzzX4s1ivKd6Cm7WGgARTqKBtM+3sxbaqwUqYaoQ@mail.gmail.com>
In-Reply-To: <CAFEp6-2eotMzzX4s1ivKd6Cm7WGgARTqKBtM+3sxbaqwUqYaoQ@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-as-result: No-10--13.139800-8.000000
x-tmase-matchedrid: EefIVvJ/ke0uv++HU7VXryRFbfQbCufdN0X64jGy2dZa78hB0x+Gafm6
	7EKzKVWWHe/Upp/4ecRkbVFFvzzCTuixK6eAKUfGfp4lMrDNO0RSJdgFmaKbI4fQwwjme4CtoTi
	8KNSjzUkRRyTkqdEBYWBKI3+PKpaFw1Ig1YPEDneRj0jujuSQmjj61oDLR3drTWyDQcBBlE3TAX
	13W70KYqZLbrmGih+G784idJ/bgoOHQaA1x89Vw1mcWIT2GKzJrPdhfR6o8Hm0r4/7hSwDxmNz3
	0pjQR3yo4NJa7SjFsq4ssz2NHTRNT0wVpvG2n4d28gAxP/Ts6IH2l80MvY9heUo4N9PjSkTthRF
	AcCnfMqntYDKPAj1Gwx3DZZB8wmHz2gUmgR2512mnAM83AFl3r3nMln9J/vi
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--13.139800-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-snts-smtp: 83EA7D9CB0D261688355A3AA22DE96749A131148931BCDEA6ED41F1B4842342C2000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_171018_994915_1339B861 
X-CRM114-Status: UNSURE (   9.95  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgNDoxMiBQTSBMb2ljIFBvdWxhaW4gbG9pYy5wb3VsYWlu
QG9zcy5xdWFsY29tbS5jb20gd3JvdGU6DQo+IE92ZXJhbGwsIGl0IGxvb2tzIGdvb2QgdG8gbWUs
IGp1c3QgYSBzbWFsbCBjb21tZW50Lg0KWy4uLl0NCj4+ICtjb25zdCBzdHJ1Y3QgbXRrX3BvcnRf
b3BzICptdGtfcG9ydF9nZXRfb3BzKGVudW0gbXRrX3BvcnRfdHlwZSB0eXBlKQ0KPj4gK3sNCj4g
WW91IG1heSB3YW50IHRvIGFkZCBhIGJvdW5kcyBjaGVjayBhZ2FpbnN0IFBPUlRfVFlQRV9NQVgg
aGVyZSBhbmQNCj4gcmV0dXJuIE5VTEwgKG9yIGFuIGVycm9yL25vLW9wIG9wcyBzdHJ1Y3R1cmUp
IGZvciBhbiBpbnZhbGlkIHR5cGUuDQo+IE90aGVyd2lzZSwgdGhpcyBmdW5jdGlvbiBwcm92aWRl
cyBsaXR0bGUgdmFsdWUgb3ZlciBkaXJlY3RseQ0KPiBkZXJlZmVyZW5jaW5nIHRoZSB0YWJsZS4N
Cg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3IGFuZCBzdWdnZXN0aW9uLg0KDQpJIGFncmVlIHRoYXQg
YWRkaW5nIGEgYm91bmRzIGNoZWNrIHdvdWxkIG1ha2UgdGhpcyBmdW5jdGlvbiBtb3JlIHVzZWZ1
bCBhbmQgcm9idXN0Lg0KV291bGQgeW91IHByZWZlciBtZSB0byBpbmNsdWRlIHRoaXMgY2hhbmdl
IGluIHYxNiwgb3IgYWRkcmVzcyBpdCBpbiBhIGZvbGxvdy11cCBzZXJpZXM/DQoNCklmIHYxNiBp
cyBuZWVkZWQsIEkgd2lsbCBhbHNvIGFkZHJlc3MgdGhlIFNhc2hpa28gaXNzdWUgYW5kIHRoZSBj
b21taXQgbWVzc2FnZSBpc3N1ZSBvZiBwYXRjaCA1LzYgaW4gdGhlIHNhbWUgcmV2aXNpb24uDQoN
ClRoYW5rcw0KSmFjaw==

