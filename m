Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27048606A331
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 08:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jVjGDoxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gxGz9rBXJ5nzUpwX1Yaw/0DnQEyjlE5LSotXGXiosU=; b=jVjGDoxLuNkfIWdZSAe1Tq8ZG1
	1FjAeIH0aDSNhSJ5muY6359WXBntjXSRV6YIrBmifijEV4mVlPGbL6WfNEHlTCTMvkadnD6e/OCSr
	zTxadfxOSd9ZWdR3DRmx6UthCyaV2ok6JcNE0FVUHB7jc1P6wVmENNZbXSNKg6N2gYuhFPGIPRNWI
	xfMVZsIafYC3zx+W6GHa8pGZxQMsoYLu8jy3RuWuVdA2me0toXTP7U7ZJamDWwG8Wyg8j6GcqkJYb
	9pHWBfca7zeqv4pig+3nTZzJPcGSe+5Y+NFZ6CuJKwmCiiWFCmHvIil+eIIzKfBDxlgHlGWrfcLPN
	7ktaNXEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNnw-00000009tLy-3cWF;
	Tue, 15 Dec 2026 08:22:36 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef21.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNnt-00000009tKo-0wor;
	Tue, 15 Dec 2026 08:22:34 +0000
X-UUID: aafc1844f86011f1b2470fb4f881575f-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:9eb1455f-d9f9-4bfd-9112-1cf9d19347b2,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:291e20b,CLOUDID:1460d365-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|110|111|160|836|865|888|898,TC:-5
	,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|95|82|106|1,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: aafc1844f86011f1b2470fb4f881575f-20261215
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 829426352; Tue, 15 Dec 2026 16:22:29 +0800
X-UUID: a8747e54f86011f1ac5ad32317dbfffb-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:e8d32a46-3ea5-4c86-a57c-72e58f667744,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:e276073,CLOUDID:ae347480-c576-464b-9e08-55dc2457f29e,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:81|82|83|102|110|111|160|836|865|888
	|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|95|82|106|1,File:130|13
	2|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR
	:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a8747e54f86011f1ac5ad32317dbfffb-20261215
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 909055440; Tue, 15 Dec 2026 16:22:25 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:22:19 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:22:19 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov
	<ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	"Jakub Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Wen-Zhi
 Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
	"Minano Tseng" <Minano.tseng@mediatek.com>, Matthias Brugger
	<matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "Simon Horman" <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH net-next v15 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Topic: [PATCH net-next v15 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Index: AQHdjG1mSiyG1WCaBEyzkpENXueV3A==
Date: Tue, 15 Dec 2026 08:22:19 +0000
Message-ID: <f269bbadf63d4bda9647c1137f910aa8@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
In-Reply-To: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10-1.140300-8.000000
x-tmase-matchedrid: 53GNlzVSQfQuv++HU7VXryRFbfQbCufdN0X64jGy2dbVc/AFNTvLS/iZ
	ZN0os1WwHuuwN1q4zctObGioDMW/ZRHh5mn/yjXrAZiMK6zpatXn0oaU6WM+++biR+ph1AkZbSL
	vWXHFfnY40bcirnOZncq80Y2YbRJTr54JIx46I6RsGRtqiNjgbFmur05CscKy0Um8j0thxXcibG
	dC+CRqLQObIzLs3GAW/qYMLDrWyWNoJrF8WyJAD0/BLx+/Q8pBaLOT04gKgM3CeEkTYgnf3RvjL
	ePnqBYXHUX8iasvtFnB2ioifc+0GRnR4liyF12tCBZOW01Z1h7f0ic5zgpSMaAgCgKCG9lmDP7y
	s8dRrrEdy+NYmKKLmVrVflnGTvH9
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10-1.140300-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 6FF1C8103105EECC3B52D9EAFED7DB92548D44BACA8C5F4D067C27E0A2DB91CA2000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_002233_556969_47EC6843 
X-CRM114-Status: UNSURE (   8.06  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SSd2ZSByZXZpZXdlZCB0aGUgU2FzaGlrbyByZXBvcnQ6DQoNCiAgaHR0cHM6Ly9uZXRkZXYtYWku
Ym90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjA5LXQ5eHhfZHJpdmVyX3Yx
LXYxNS0wLTE0ZDFjYTM4MmU3NSU0MGNvbXBhbC5jb20NCg0KYW5kIGNvbW1lbnRlZCBvbiBhbGwg
NiBNZWRpdW0gZmluZGluZ3MgYWNyb3NzIHRoZSBwYXRjaGVzLg0KDQozIG9mIHRoZSBNZWRpdW0g
ZmluZGluZ3MgKHR3byBvbiAxLzYsIG9uZSBvbiA2LzYpIGFyZSBsZWdpdCwgYWxsIHdpdGgNCmxv
dyBwcmFjdGljYWwgcmlzazoNCg0KLSBTYXZlZCBjb25maWcgc3BhY2UgKDEvNik6IEkgY2FuIGFk
ZHJlc3MgaXQgaW4gdGhlIGZvbGxvdy11cCBzZXJpZXMNCiAgdGhhdCBhZGRzIHJlc2V0IHJlY292
ZXJ5Lg0KDQotIExhdGUgZG9vcmJlbGwgcmVzZXQgKDEvNik6IEkgd291bGQgcmF0aGVyIGxlYXZl
IGl0IGFzIGl0IGlzLiBJdCBpcyBhDQogIHJhcmUgZGV2aWNlIGZhdWx0LCBhbmQgYSBsb25nZXIg
d2FpdCB3b3VsZCBob2xkIHVwIHRoZSB3aG9sZSBob3N0Lg0KDQotIEJsb2NraW5nIHdyaXRlICg2
LzYpOiBpdCBpcyBiZXR0ZXIgYWRkcmVzc2VkIGluIHRoZSBXV0FOIGNvcmUsIGFzIHQ3eHgNCiAg
YmVoYXZlcyB0aGUgc2FtZSB3YXkuIElmIG5lY2Vzc2FyeSwgSSBjYW4gc2VuZCB0aGF0IGFzIGEg
Zm9sbG93LXVwLg0KDQpUaGFua3MsDQpKYWNrDQoNCg==

