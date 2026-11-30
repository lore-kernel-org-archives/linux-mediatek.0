Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193EF606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 11:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t5xAJ00q;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gmWvE+b+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bWlJ0iA1vICjtLT5RTqlCsC0e6Oiq7+2SnnqiIxm3mM=; b=t5xAJ00q3/hAtIWCQiEI5VsUhX
	A2bD4Bk8KHWGxMDTr/ar4huorWd0fL/yNUzHUstQGppITF9gRd9JvaIFQZ984cq7KrVyzTxxeFw0O
	GU5d61MDHWPaifHCTNvF3SyZ5Tvyg6nRuyZo3/LIU5jMqw51qgBfd3TdP7Oky5N8cwdRa1AfzLSd3
	i7zmP2rfQVgRKIwJ7cjYdr5D1XWsknSWF3nc9K1GY8Iw7QTp7XirmShR6x/M4uYcsmVyO9zMu8ypR
	jqY5NHTJddwlzONos9gTgUYO/EqZILZ0ZOo8wghszOvmzgSK/hK0HKG4C2O9e/rsPFhulIas0dJvP
	Y7QUGGfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzzF-00000004QFG-3TCa;
	Mon, 30 Nov 2026 11:56:01 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzxl-00000004PDN-0p9N
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 11:54:35 +0000
X-UUID: c84180a4ecb411f1a170bf5142e12a73-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=bWlJ0iA1vICjtLT5RTqlCsC0e6Oiq7+2SnnqiIxm3mM=;
	b=gmWvE+b+VDXkwOcojQ3RFTUqzDaBIJTwDzN8xhaL8LxxXp7Fy6Uj5uRs8eJQ4mGNLAzkhC+/4TDC9NLKzLrysXRzRyjWOxdHLQS6bzA60f4lZeHCb+jvpf0ldG19HkdXmxNcR38rwH48CmsYs28x2ov5sunGzLvZUFbrU0YpZIo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:33c7c7ce-d5d5-4b41-80ae-b8508c85440c,IP:0,U
	RL:0,TC:0,Content:8,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:8
X-CID-META: VersionHash:b0318ac,CLOUDID:24d8421a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c84180a4ecb411f1a170bf5142e12a73-20261130
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1336094286; Mon, 30 Nov 2026 04:54:22 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 19:54:19 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 19:54:19 +0800
Message-ID: <b1130bd533ed2f5bf6a4c28e48cf2d9c9f685c44.camel@mediatek.com>
Subject: Re: [PATCH v3 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
From: Peter Wang <peter.wang@mediatek.com>
To: <iasnezhkov@gmail.com>, <stanley.chu@mediatek.com>,
	<martin.petersen@oracle.com>, <James.Bottomley@HansenPartnership.com>
CC: <matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <phone-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Date: Mon, 30 Nov 2026 19:54:19 +0800
In-Reply-To: <20261130103406.96018-3-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
	 <20261130103406.96018-3-iasnezhkov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_035429_250345_245A483E 
X-CRM114-Status: GOOD (  10.44  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-30 at 10:34 +0000, Ilia Snezhkov via B4 Relay wrote:
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>=20
> ufs_mtk_is_clk_scale_ready() only requires ufs_sel, ufs_sel_max_src,
> and
> ufs_sel_min_src, and _ufs_mtk_clk_scale() already gates FDE clock
> scaling behind clk_fde_scale (mclk->ufs_fde_max_clki &&
> mclk->ufs_fde_min_clki). However, _ufs_mtk_clk_scale() still returns
> early on !fde_clki.
>=20
> Because of that check, platforms without FDE clock scaling currently
> have to provide dummy ufs_fde entries in DT (pointing ufs_fde_min_src
> and ufs_fde_max_src to the same clock); otherwise
> _ufs_mtk_clk_scale()
> silently becomes a no-op and neither switches ufs_sel nor updates
> dvfsrc-vcore when called from devfreq scaling, suspend/resume, or
> ufs_mtk_fix_clock_scaling().
>=20
> Only require clki (ufs_sel) in _ufs_mtk_clk_scale(), and gate
> clk_fde_scale on fde_clki being non-NULL alongside its min/max
> parents
> so platforms that do not use FDE scaling can omit the ufs_fde clock
> settings.
>=20
> Fixes: 5e5976f5242d ("scsi: ufs: host: mediatek: Support FDE (AES)
> clock scaling")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---


Reviewed-by: Peter Wang <peter.wang@mediatek.com>

