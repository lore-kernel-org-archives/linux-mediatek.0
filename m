Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC94606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCb9TI0E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4PBpiYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1uJDGSuqk284jQOGsYnhsWxeM7zApyMCrws8spleYFg=; b=uCb9TI0EDsCCyg
	mSomYyN6b2nt7l+Pl6pgLt+ZECfH3FN1ZdGCsqk4EX+mgxjBRQB+IghxeQ0D9f+p5S7i1OtaF5KWb
	Pk8BFEkA1SM+Q3Uk0NvovJ4ywZG5EwmYCvCCHgq7eJP4gFGUg8bhUAMkdMngX31UT7XRVUKTyn7ei
	RFmzDSOo/kOnaXgWl8ueuR94ce7gdbke/bwN2Wx+uOgKDqcoZGVUgTZiH8goZVGYTiqO9HPcuggz6
	yfrQVyC1nOchfv5wZ2bCIghI0CGwG2dLYewEJBaVXYs1Gk1Bmj58WmSU/xF/4p87W9f2oTaaOHwKe
	yc3DHFUG6eFC6f1MXvIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEbB-0000000BVST-2vCe;
	Wed, 09 Dec 2026 10:08:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEaV-0000000BVIK-3RGJ;
	Wed, 09 Dec 2026 10:07:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47DE6621C7;
	Wed,  9 Dec 2026 10:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5441F00A17;
	Wed,  9 Dec 2026 10:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810871;
	bh=1uJDGSuqk284jQOGsYnhsWxeM7zApyMCrws8spleYFg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=D4PBpiYJear0mtDvsUN27Oqy3uatioEvpLHAydX+Bb3YuP3P6OzAXqEu+6izihSdN
	 q7GZO/JiVeMzX5iMKnbnzEOcx+RKLmTa7g12huDomVZ4k71HMG4UUY6vE9S/sQAykV
	 2Okl7jvclQdHgqO2kY47tVC4Ajl10a7ptw/cApsmESA0wWktgjq/AJF8zhuZQmfRph
	 LG/6hc9bDrm+FYESYKML99L7zcxLBhLZSjDMZYWJ2H9N9uSnYbFMaxzlX3J0xqyqEb
	 CRlOMbv4Uvtt0CoJYCL4z/lqCuJIK9Wo3xfOJ6wQeCf8wHwfA5m3a0z4HVOO2o4z63
	 XwIinAnO/Hwdg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yong Wu <yong.wu@mediatek.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Roman Vivchar <rva333@protonmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
Subject: Re: [PATCH 0/3] memory: mtk-smi: mt6797 support
Message-Id: <179681086556.84286.1548718973832556430.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:07:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 20:11:45 +0200, Roman Vivchar wrote:
> memory: mtk-smi: mt6797 support
> 
> This series adds mt6797 SMI common and SMI LARB support. SMI common
> requires both dt-bindings and driver changes, while SMI LARB only needs
> a dt-bindings update as it falls back to mt8167.
> 
> The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
> DRM support.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      https://git.kernel.org/krzk/linux-mem-ctrl/c/cc9d91d6b9b6eef1de95aa5f00c812cbeff264f2
[2/3] dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      https://git.kernel.org/krzk/linux-mem-ctrl/c/e96d5af0f552dd9296e697e444e62cd6e881775c
[3/3] memory: mtk-smi: add mt6797 SMI common support
      https://git.kernel.org/krzk/linux-mem-ctrl/c/72665ab574a7c5904f44e4744b217600bffb13c2

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


