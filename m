Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2778606A335
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 11:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3sj2Wm9x;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=INPR9dm+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F7UqbCTjGj/VXJ8Vp4rsFtvCHffvDnDsarLsugUeI6Q=; b=3sj2Wm9xiwpDhhJziGx0LDyrj7
	wyqbfkUaSw1JTfou+kbcnhEwlQZytWp2FD0Gl5/Vq8iR1I+6flrbB2/KrWeKOlm2uI44/uHWNF0aP
	3qP53tX6110ROrtRB5SrJQaEyVzdbvsOjR8/JmTGe9Oi2Ey8Oz4+S2o8MNHZDbJfsUH08Hnv3kfFm
	XbHaelojoCyEkYWNfj8tB2GR9ODZQPTtNTbhQhyBGAj6Xl6nhOby+2Fb7BgtNVjM6ZsY9JDVFYGsG
	Ki95KsY2HVUA76nAE2LDeGHDZUtNk8lDtH97w4uRM0QuBDoZAyKZY36wyIJfT0m/+4YwwiHG5TPw0
	89YykGfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisIs-00000005Y4K-01Ha;
	Wed, 30 Dec 2026 11:57:14 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisIp-00000005Y3j-0Sgi;
	Wed, 30 Dec 2026 11:57:12 +0000
X-UUID: 20c22a30044811f2a170bf5142e12a73-20261230
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=F7UqbCTjGj/VXJ8Vp4rsFtvCHffvDnDsarLsugUeI6Q=;
	b=INPR9dm+e7SuEUYK0k+1nUlt4F+M6KjpSc97EcKhQIzt290Wt53DXQSIMIHRCWwpZY0JmNJ85BwJ5ppfrZKuhwxiNTyd7+6KLKzEKUsQ0HvgiXgn8FfiTT/A4VB1BNKUhp16hbA2QqvFMM5mFgLKk64DnlnGy6ZXh/4dJYs4IV8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1e3b5b53-a5bf-47a1-b9dd-ee195baaa097,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ffad41ac-e9fc-4b00-9ecb-cbeb8fae52de,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 20c22a30044811f2a170bf5142e12a73-20261230
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1656429872; Wed, 30 Dec 2026 04:57:03 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 19:57:01 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 30 Dec 2026 19:57:00 +0800
Message-ID: <e0374d88f10d8a26fd2f70dacbb227dd7d1ecf98.camel@mediatek.com>
Subject: Re: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
From: Peter Wang <peter.wang@mediatek.com>
To: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>, Matthias Brugger
	<matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>, Eric Lin <ht.lin@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Geert Uytterhoeven
	<geert+renesas@glider.be>, Koichiro Den <den@valinux.co.jp>
Date: Wed, 30 Dec 2026 19:57:00 +0800
In-Reply-To: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
References: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_035711_158232_941F0DCE 
X-CRM114-Status: GOOD (  12.68  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-26 at 00:49 +0800, Pin-Chien Chuang wrote:
> Since commit e72323f3b09f ("scsi: ufs: core: Configure only active
> lanes
> during link"), the UFS host controller fails to probe, so an ADLINK
> LEC-MTK-I1200 (MT8195) can no longer mount its root file system:
>=20
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,r=
eported]
> [2,1]
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: link startup failed -67
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initializa=
tion failed
> with error -67
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: probe failed -67
>=20
> The SoC has one UFS lane per direction. MediaTek's factsheet for the
> MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane"
> [1].
> Without lanes-per-direction, the UFS platform driver defaults to two
> lanes. That had no effect until the core started to compare the
> configured with the connected lanes.
>=20
> Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and
> got
> the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0:
> Set
> UFS lane count").
>=20
> Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI
> node")
> Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf=C2=A0 [1]
> Link:
> https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp=C2=A0
> [2]
> Cc: stable@vger.kernel.org=C2=A0# 7.2+
> Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>


