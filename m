Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E14606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f8q6VdJ5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwTq/Dct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J6eWdjLyczqSfpoqs2Q4d79JQZfLy21WFSkOZgviMyo=; b=f8q6VdJ5RYdMDjJbjsQ44yUu51
	VkhYelP1l0dmlKXjfR8Rs659zxnsCif8bwPgTQqWi+ASsl8V+ig0EIKsOiuVMfDX4KjVnY8pSsgpH
	5Cg/3D1SOF2azqhN5rYmtNcsPT5D+a0uf8utIA3yQ6FH6hBXT2plqz/vR14ellg5FbP+2ztgQEr40
	QROfigSJ9ECn7+vna6G25aD1whrjWDLB8cakuP1zODT3rmfrreHhnzNk11l0n2lzhecDn7cmZtsjy
	uQ4Q3YHM5R5uYsonFhZOVw2QlKRoWB3HRCcz8v3WLL/rnaF5U01eX3ccD687bLQAtTO9tgzoeC5tO
	MAUgeEMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYI-0000000ASKU-1zLa;
	Tue, 22 Dec 2026 10:57:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXt-0000000AS7q-0QCs;
	Tue, 22 Dec 2026 10:56:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9908D452E4;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D1B1F008B3;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=J6eWdjLyczqSfpoqs2Q4d79JQZfLy21WFSkOZgviMyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VwTq/DcteV3k2eNRVaYcUTCcvwwsURSQj2MQ6Z7xAej4i0BufDBdD6TncS01tKEvC
	 bLjasDnZiaGafvIedLKKrzMNGaWK94CaCHDaCJO6RwAr9va1obK9G3B/QA8HL2Ck8q
	 NevIhdK0tNoEW7PWpKE3W6B7in+54SZm+Oldqiv5GNgpzNG1X1CNu/jNGC+ZYdZ8KK
	 gTwhvqOJ+PEO718c+MWlMQggJn3w+x2nFC095N3QPxg5LlYXpck5MmkeGLe+AQS/vJ
	 HPej0qUDEqKO0yYDRM6aJdnrtd3Qx2jvWkRL9b5sDVgidy+JtRl7mVyGzRbhS7IHs/
	 SYunRXL5Mj5qA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-mediatek@lists.infradead.org, 
	Thomas Gleixner <tglx@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835
 system timer
Message-ID: <20261222-formidable-furious-carp-db4bbc@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 00:02:10 -0500, Haipeng Lin wrote:
> The MediaTek MT6835 system timer (SYST) is compatible with
> mediatek,mt6765-timer.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





