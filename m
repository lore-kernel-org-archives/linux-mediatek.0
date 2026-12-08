Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26D2606A691
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ELDK9gSi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d34VjTyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XS3vgCSgYWcQ8Puvm2Cq6LbZxsx7/mR41Js4jnwJzLU=; b=ELDK9gSiCJnHjfpd9FlpQedpLN
	gwBtDwXan/gfMB54+JgJd9ouWvwqvYxRGpKOfqafSWvlWnDtKJos5buTG+8WzqZVKbHVaYBlPB5MY
	/vzF1Te2c7DgLzmA0M514G1vVOUWaWHqaFCEDYTEFg86Tj40ZMN2cDCzq63nk6wvfI75sCx/qieqZ
	Sa+HN9LUJyl/JQRyvbmmXBsPv1w0zfZNx4w7j+rJ9eranB/WkzzUhZVKYaIAsbv6lAYaQrnJTj+dT
	4yzoN5J+hnYwcCpdtUH9OpFIZtAIrvC8KfJ+gAzNjqpSqh+W9Af2wjXlOk6ZCxKtnNmHIJdphYecv
	yDv/NDrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0XT-0000000A59m-1fgT;
	Tue, 08 Dec 2026 19:07:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0XP-0000000A567-1GTl;
	Tue, 08 Dec 2026 19:07:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B700145906;
	Tue,  8 Dec 2026 19:07:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB8C1F00A2C;
	Tue,  8 Dec 2026 19:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756862;
	bh=XS3vgCSgYWcQ8Puvm2Cq6LbZxsx7/mR41Js4jnwJzLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d34VjTytSc6lWNXnqAlDtGxnoYihtWElG4tsFq3CUc6dT2Y4pwy9bubmnEhXOfi+o
	 9bdC5NnAIm71wwHAk4ZIlVu2hXCx6v0pujlR5wA2yqYivHg4HykXGsMBlZCdCJIhKU
	 ycUZGe5fHnUf/FclJCL8YMhV9zm+/eI5xeKrDy3fOvjJpUj5fICBohkqhabOWQjWK6
	 EE/JZ1KA71AVcCaB4kit/xjWXZnyViZV8oCSZphUGPdBGegbCoctKfHns8tOgN4w95
	 3Pe39TNdYldjtJBbmORhaPwWtf3sFlYkF6l7Ez/6gjzespphNjdkNNOqq9TKoLsCPO
	 4zl12lnYBhzsg==
Date: Tue, 8 Dec 2026 13:07:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>, linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/3] dt-bindings: memory-controllers:
 mediatek,smi-common: add mt6797
Message-ID: <179675685879.1896040.4106936685844138382.robh@kernel.org>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 20:11:47 +0200, Roman Vivchar wrote:
> Add compatible string for mt6797 SMI common.
> 
> While here, also wrap 'generation 2' list to 80 characters.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/memory-controllers/mediatek,smi-common.yaml  | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


