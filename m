Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0311C606A680
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 06:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUKQsozV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bu5cJH5PapBCWZQJshDQXe/ZW5KIqrekT6Y8Q35jxCw=; b=aUKQsozVx/v7SeD58biMJdbnHZ
	X7rkeF9Lox8nT4GLYk5vPbsAov3rK7yM7Ud85FoQj6kVvHZtoY7rhu1uD2SVfOEIOt0gLmVumVy23
	AnG5d3YwCdjZ4c0dKsl025MRybS0vkwzcZoJIwTGLyR0EuI0/lnZWIoIurtNAz8KquiuWc4+yPBy0
	mPyJcPvLUN2n2wzMkYWJFFv/4XqK+ds87whzyoRRgm/rph/v01P5y/rdYipoZnIAkNJ5GU3LhBqRy
	i93KjaYh8tB66Ln9yIKldqX/UMPw1GVd6cn6vk/UsVEMQLxe9ZjM4qIOnd8mjhf0IY7eS9JFNULZz
	OFONPxuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMgm-0000000GmWO-2CyW;
	Fri, 04 Dec 2026 06:22:36 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef21.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMfu-0000000GmRt-0byU;
	Fri, 04 Dec 2026 06:22:33 +0000
X-UUID: f5a3c7f2efaa11f1b2470fb4f881575f-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:3e2304b6-cfa6-4971-9939-fb7c532279d3,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:291e20b,CLOUDID:3d382c67-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|110|111|836|865|888|898,TC:-5,Con
	tent:0|15|50|99,EDM:-3,IP:nil,URL:11|82|106|1,File:130,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f5a3c7f2efaa11f1b2470fb4f881575f-20261204
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 585253176; Fri, 04 Dec 2026 14:21:36 +0800
X-UUID: f2ca8084efaa11f1907ca11d1ee29896-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:ebca9c52-0581-4234-a911-17da5398f222,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:e276073,CLOUDID:3aa7721a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:81|82|83|102|110|111|836|865|888|898
	,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|82|106|1,File:130,RT:0,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f2ca8084efaa11f1907ca11d1ee29896-20261204
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 757925881; Fri, 04 Dec 2026 14:21:32 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.43;
 Fri, 4 Dec 2026 14:21:22 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 14:21:22 +0800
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
Subject: Re: [PATCH net-next v14 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Topic: [PATCH net-next v14 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Index: AQHdg7euPn3CyuHhlU6zwtOx6svw8A==
Date: Fri, 4 Dec 2026 06:21:22 +0000
Message-ID: <d845b634f18e40dea3e454e73b7d1438@compal.com>
References: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
In-Reply-To: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-as-result: No-10-0.755400-8.000000
x-tmase-matchedrid: CEwNJ/T/RZQuv++HU7VXryRFbfQbCufdN0X64jGy2dbVc/AFNTvLS6UL
	ir+3UWogEiKTmSPOUFeBp1xIMJ/Z+hl+HGk69aVusB15x1ZALMW9lzVGWamWgI1g3zDt1sv5UBU
	hyXVOSdoGhuFLY/rERHGDuy8y1qku3W6IHoa8uBASPBCwN1yGzYsAMg/4cQi8/jLdwIC9nJ1UJ6
	D79McjIj9XlKtYXlttXq4COjUSyiVpPS7HNHW7GDHWNbjrVXjuM7RaD7LrC5od/NUyeWJTWZ5M3
	dwRdO5RZqiMopeY1U5wKbJm8PBDLa3lqFG8MgYtra3VVcd6EV7qoUyAmDhSfw==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10-0.755400-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-snts-smtp: 84B842D111B52CA0BAE1440884C933C77738ECBD4EF5EAB00038B4FFF3CDAAD12000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222223_861542_A5EE862F 
X-CRM114-Status: UNSURE (   5.38  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SSd2ZSByZXZpZXdlZCB0aGUgQ2xhc2hpa28gcmVwb3J0Og0KDQpodHRwczovL25ldGRldi1haS5i
b3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjEyMDItdDl4eF9kcml2ZXJfdjEt
djE0LTAtMDhlYmM4NzBlYTk0JTQwY29tcGFsLmNvbQ0KDQphbmQgY29uZmlybWVkIDUgTWVkaXVt
IGlzc3VlcyBhcmUgbGVnaXQuDQoNClRoYW5rcy4NCg0KcHctYm90OiBjcg==

