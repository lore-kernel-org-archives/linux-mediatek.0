Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B66606A693
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmKng18L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+jcDaYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7nv/JMLBohESzTF0LqZAbQIg9aKKIY0U/2I859XmzgQ=; b=LmKng18LUSy395BTLinu5agrEU
	0JHLxrqXOOFhP6TLTg+npnuWVXMaiMpx+p87tpCK+jLiHjq85PdAlfS2vOJ9C7FSaDsgxAbUJyoZt
	kmheXM1HGT4JT74UGwMluYL/MLBUC21wdx1GO6Oy080QgZSz/U7q3I8xOs6OYjoVRBdUtcUqbt+pB
	ym1DisndWPnEu+urCWi0Lh4VS2eAQrOr5D+RVtdlP1zoWLvLZXRmHFu43lVdfqPMBHRjg3ymBHSdu
	5igdKfy//458z2fPoJoQa8Avp3nO7MxfYcFGw+ZGkPU8lScnLqz/Zq4L2bSU9RCbgUaHXbLYj6qdh
	wv8OOnjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWjQ-00000003y8U-2VqI;
	Tue, 29 Dec 2026 12:55:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWjE-00000003y1X-2WS4;
	Tue, 29 Dec 2026 12:55:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF3EB6156C;
	Tue, 29 Dec 2026 12:54:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4452C1F000D9;
	Tue, 29 Dec 2026 12:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548899;
	bh=7nv/JMLBohESzTF0LqZAbQIg9aKKIY0U/2I859XmzgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j+jcDaYDGM8PcvXsv7vKYAVu20+sTxKYFoiUnapjlavfxDpKsc4OyhXeguPrq3V6l
	 X7PGioG7S8kbh+4Yeweaxh1LQmcl+OuAMlUMMhsWw5FJD59kph70Wn+yF+oliHPmmv
	 Zm7ifPrwEnE83TBoojkGehyrehIEm88JtJBfvS3k8fif7vJSw4EeXe9j/m2UsDF/GG
	 WXiXClY6Nc8U1xFRcr/8BpQbwtIlNUGM1ufNsMAV2eOV4bbvrztAQ5hbl2DLej6Z4m
	 8s7MlPw2E7i69j/BQKiOi4ZTCoiDGREQDAMR3gUtOf6jsrD4CUy2WIxwKYkxhKXeHP
	 WZBcNdAaOOCFA==
Date: Tue, 29 Dec 2026 13:54:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: congcong.yao@mediatek.com
Cc: Yong Wu <yong.wu@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Zhengnan Chen <zhengnan.chen@mediatek.com>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Message-ID: <20261229-roaring-avocet-of-assurance-c3b1a0@quoll>
References: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 05:26:13PM +0800, Congcong Yao via B4 Relay wrote:
> From: Congcong Yao <congcong.yao@mediatek.com>
> 
> The MT8189 memory port binding assigns IDs 0 through 12 to its
> 13 SMI LARBs, while the OSTD table uses physical LARB numbers.
> The driver indexes the table with the binding ID, so some LARBs
> receive incorrect OSTD settings, while those without an entry
> retain their default settings.
> 
> Prefix the MT8189 SMI LARB ID macros so mtk-smi can include the
> header alongside other MediaTek memory port headers. Use these
> IDs as the OSTD table indices.
> 
> Fixes: 771c036d72ee ("memory: mtk-smi: Add MT8189 support")
> Signed-off-by: Congcong Yao <congcong.yao@mediatek.com>
> ---
> Use the MT8189 binding IDs to select the OSTD values for each LARB.
> The per-port OSTD values and the numeric binding IDs are unchanged.
> 
> Based on linux-next commit 742bc5bf1c12.
> 
> Changes in v2:
> - Use named MT8189 binding IDs as OSTD table indices, as suggested by Yong Wu.
> - Prefix the binding's LARB ID macros with MT8189_ to avoid name collisions.
> - Add the Fixes tag.
> - Link to v1: https://patch.msgid.link/20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com
> 
> Changes in v1:
> - Reindex the MT8189 OSTD entries to match the binding's LARB IDs.
> ---
>  drivers/memory/mtk-smi.c                           |  46 +--
>  .../memory/mediatek,mt8189-memory-port.h           | 394 ++++++++++-----------

Bindings are always separate, along with a proper explanation/reason why
doing that.

Best regards,
Krzysztof


