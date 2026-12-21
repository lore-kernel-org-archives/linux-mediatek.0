Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51541606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agB9s4Fo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tNCxd6g7jG2e+P4zqFBTT18knwsAp0hB+e4xfVX9XeM=; b=agB9s4FoZBOPW7igPPqmBoNMhZ
	lwglDzUL4WGSgdh5Ktl+2letQ0qusBwxSZuv91Ok7ei45RX0zUlJ5TRcBqMRPrUSehKoP2JIJqG43
	Oviv6eX6dZ1ViiIX/h9UYb+DvMktjXJoirWnKnL2yqQ1c2K+c+ByZkz4LlRlcXUg2UUJl3me2/Yfl
	sakQYnnw8soesbEkjxaSY9BgnZSpgd2ZkzpQpJ7NIRrK0Ufw70v+JF+3u7TGYIS5Bs1LtwZe96wFV
	ltzxH8+N3kUkYqXXUP4IN4yWklRrY+JSDWDxWTpDXCVyM26npISpVUzLcSQKPRbGr7h1Akw1xaYzC
	3pmV+dFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXTo-00000007JlI-1lnp;
	Mon, 21 Dec 2026 07:06:44 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef22.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXTj-00000007JhU-3sak;
	Mon, 21 Dec 2026 07:06:43 +0000
X-UUID: 09a4d2ccfd0d11f1a87c2323a98e90a4-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:dc8b6c68-0af8-4656-9d52-c2d30c4ed6ca,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:8b63ff37-dbef-4705-a730-6bd30eefe97c,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|110|111|160|836|865|888|898,TC:-5
	,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 09a4d2ccfd0d11f1a87c2323a98e90a4-20261221
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1775735184; Mon, 21 Dec 2026 15:06:26 +0800
X-UUID: 05f6e9b2fd0d11f1ac5ad32317dbfffb-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:c41f4843-4953-4075-bae1-1df35951821b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:a52da51f-1352-46f9-81ca-163eabc89a46,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:81|82|83|102|110|111|160|836|865|888
	|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 05f6e9b2fd0d11f1ac5ad32317dbfffb-20261221
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 199444034; Mon, 21 Dec 2026 15:06:20 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.58;
 Mon, 21 Dec 2026 15:06:17 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 15:06:17 +0800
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
Subject: RE: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Topic: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
Thread-Index: AQHdj1fXMRbGeR8rZEKFIg45kUcvwLdnEyVH
Date: Mon, 21 Dec 2026 07:06:17 +0000
Message-ID: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com>,<CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>,<4e54025ee70546f39babd5004ef03f1c@compal.com>
In-Reply-To: <4e54025ee70546f39babd5004ef03f1c@compal.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30394.003
x-tm-as-result: No-10--13.234200-8.000000
x-tmase-matchedrid: 8HRzLDxxDPAuv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qq89
	5HEdohSr6lROzfyovSMbbM6ONf13oP727BwjV4sgVkHd5sq6oNkLIdoQ6AS33WFHYdhaPYOmDPL
	1VHsk9hVdU9cAoEitf6IXAKUUaKgeDJ6ugM/hXwufjg/zHzMGiePTw1BlnpaBy8NzRUdZOSjSew
	qGDw3WYs3GzY8QjNix6XnLFbJ/PHTgjBvUBRDXdYWEan0Y08Ot7dPAJIBRcp2YPMW8thPISwvqx
	MYbk0eHSbjsR81bIFuzIXJaYEOGYFD34UJ1p+WwfRH3rxZcvd9krVIXZHd52KhyOgJZ8qjDCklw
	nVOPOZ4ZnN6pCtYeaSD9evC/Zw6xbsT0kBZNrmUMfiba6PAK2zoK7X1W2DKDIJ0acngMLQa+ta5
	wRAKZOQObIzLs3GAWEgg3cwDHl/0/UxrOAvMRBXGDuy8y1qku3W6IHoa8uBASPBCwN1yGzYsAMg
	/4cQi8il/Tr8kJxaVPCooUxW5iZcBpJIEXYOYheekVHv/u3nR6AbB6HD8Qeg==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--13.234200-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30394.003
x-tm-snts-smtp: 21EEE0375C641863B920B23CF02F09FE38A081198835D4053B82358C3250CAB12000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_230640_276578_2F39F46A 
X-CRM114-Status: GOOD (  16.71  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgOToyNSBBTSBXdS4gSmFja0JCIChHU00pIDxKYWNrQkJf
V3VAY29tcGFsLmNvbT4gd3JvdGU6DQo+IEkgYXNzdW1lIEkgc2hvdWxkIGFkZHJlc3MgdGhpcyBp
biBWMTYgYnkgbW92aW5nIGFsbCB0aGUgaW5mb3JtYXRpb24NCj4gaW50ZW5kZWQgZm9yIFNhc2hp
a28gaW50byB0aGF0IHNlY3Rpb24gYW5kIGtlZXBpbmcgdGhlIGNvbW1pdCBtZXNzYWdlDQo+IGNv
bmNpc2UuIElzIHRoYXQgY29ycmVjdD8NCg0KSGkgTG9pYywNCg0KVG8gbWFrZSB0aGlzIGNvbmNy
ZXRlLCBoZXJlIGlzIHRoZSBzaG9ydGVuZWQgY29tbWl0IG1lc3NhZ2UgZm9yIHYxNjoNCg0KICBu
ZXQ6IHd3YW46IHQ5eHg6IEFkZCBGU00gdGhyZWFkDQoNCiAgVGhlIEZTTSAoRmluaXRlLXN0YXRl
IE1hY2hpbmUpIHRocmVhZCBzeW5jaHJvbml6ZXMgdGhlIGFjdGlvbnMgb2YgdGhlDQogIG90aGVy
IG1vZHVsZXMuIEV2ZW50cyBmcm9tIHRoZSBkZXZpY2Ugb3IgdGhlIE9TIGFyZSBhcHBlbmRlZCB0
byBhbg0KICBldmVudCBxdWV1ZSBhbmQgaGFuZGxlZCBvbmUgYXQgYSB0aW1lOyBhZnRlciBlYWNo
IHN0YXRlIHRyYW5zaXRpb24gdGhlDQogIEZTTSBub3RpZmllcyB0aGUgbW9kdWxlcyB0aGF0IHJl
Z2lzdGVyZWQgZm9yIGl0LiBUaGUgc3RhdGVzIGFyZSBPRkYsDQogIE9OLCBCT09UVVAgYW5kIFJF
QURZLg0KDQogIFRoZSBGU00gYWxzbyBydW5zIHRoZSBIUzEvSFMyL0hTMyBydW50aW1lIGZlYXR1
cmUgaGFuZHNoYWtlOiB3aGVuIHRoZQ0KICBkZXZpY2UgcmVwb3J0cyB0aGF0IGl0IGlzIHJlYWR5
LCB0aGUgaG9zdCBvcGVucyB0aGUgY29udHJvbCBwb3J0LCBzZW5kcw0KICBIUzEgd2l0aCB0aGUg
ZmVhdHVyZXMgaXQgc3VwcG9ydHMsIHBhcnNlcyB0aGUgSFMyIHJlcGx5IGFuZCBjb25maXJtcw0K
ICB3aXRoIEhTMy4gTUQgYW5kIFNBUCBlYWNoIHJ1biB0aGlzIHNlcXVlbmNlLCBhbmQgdGhlIEZT
TSBlbnRlcnMgUkVBRFkNCiAgb25jZSBib3RoIGFyZSBkb25lIChNRCBhbG9uZSBvbiBhbiBNRC1v
bmx5IGRldmljZSkuDQoNCiAgVGhlIG90aGVyIG1vZHVsZXMgZm9sbG93IHRoZSBzdGF0ZSB0cmFu
c2l0aW9uczoNCiAgIC0gdGhlIHRyYW5zcG9ydCBsYXllciBpcyBpbml0aWFsaXplZCBvbiBPTjsN
CiAgIC0gQ0xETUEgaXMgYnJvdWdodCB1cCBvbiBCT09UVVAsIHdoaWNoIGFsbG9jYXRlcyBpdHMg
RE1BIHBvb2xzIGFuZA0KICAgICB3b3JrcXVldWUgYW5kIHJlZ2lzdGVycyBpdHMgTVNJLVggaW50
ZXJydXB0LCBhbmQgdG9ybiBkb3duIG9uIE9GRjsNCiAgIC0gdGhlIHBvcnQgbWFuYWdlciBlbmFi
bGVzIHRoZSBjb250cm9sIHBvcnQgb2YgdGhlIHNpZGUgdGhhdCBpcw0KICAgICBoYW5kc2hha2lu
ZyBvbiBCT09UVVAgYW5kIGRpc2FibGVzIGV2ZXJ5IHBvcnQgb24gT0ZGLg0KDQogIFJlZ2lzdGVy
aW5nIHRoZSBDTERNQSBpbnRlcnJ1cHQgaXMgd2hhdCBtYWtlcyB0aGUgVFggYW5kIFJYIGNvbXBs
ZXRpb24NCiAgcGF0aHMgb2YgdGhlIGVhcmxpZXIgcGF0Y2hlcyBydW4sIHNvIHRoaXMgcGF0Y2gg
YWxzbyBhZGRzIHRoZSBpbnRlcnJ1cHQNCiAgaGFuZGxlciwgdGhlIHJlY292ZXJ5IGZyb20gYSBx
dWV1ZSBlcnJvciBhbmQgdGhlIHF1aWVzY2Ugc3RlcCB0aGF0DQogIHRlYXJkb3duIG5lZWRzIGJl
Zm9yZSB0aGUgcXVldWVzIGFyZSBmcmVlZC4NCg0KICBBIG1vZGVtIHRoYXQgcmVzZXRzIGJ5IGl0
c2VsZiB3aGlsZSB0aGUgZHJpdmVyIGlzIGJvdW5kIGlzIG5vdCBoYW5kbGVkDQogIGJ5IHRoaXMg
c2VyaWVzOiB0aGUgZGV2aWNlIGhhcyB0byBiZSByZWJvdW5kLg0KDQpUaGUgcmVtb3ZlZCBkZXRh
aWxzIGFyZSBjb3ZlcmVkIGJ5IGNvZGUgY29tbWVudHMgb3IgbW92ZSBiZWxvdyB0aGUNCiItLS0i
IGxpbmUuIElmIHRoaXMgaXMgT0ssIEkgd2lsbCBkbyB0aGUgc2FtZSBmb3IgdGhlIG90aGVyIHBh
dGNoZXMuDQoNClRoYW5rcywNCkphY2s=

