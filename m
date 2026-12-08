Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5298606A33B
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HL69Anvb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0zfugli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2sys9lTIlXa+he7+9IBOh7VPksa7e83pPgSDBISZFnQ=; b=HL69AnvbV83WG8lQ2m/CFjWJEm
	MdGSj+h9UnaPwFsyr0EqI7r0emyZ7oyFlGjWYZibfEEosPlKp1okMU2EkcCI6Dx2oZVNp7kv45bC9
	bY2KXocK77Vv7xgeLDsMs/PI64hjgHFO60o2VvfhTrUeP6AYlcHZPdkMS5N4WNzFr02iVppKoW5sa
	Jprj4G8jUQahvXivCcep3E9dTp14F/mVMxWFlDcLw0CAMJm06OcVJfNuS3UQaFrb7jjRpYm3qo5Cg
	yZd/T0IQqfDD4HqPwS7ihu4rA4vUF50w8D49avdqV2zwKB3qprm/zs8na7dgXvyhkooy4TEPebBXO
	z2GiLlRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Wn-0000000A4qb-2pIY;
	Tue, 08 Dec 2026 19:07:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Wm-0000000A4pC-247J;
	Tue, 08 Dec 2026 19:07:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF14944547;
	Tue,  8 Dec 2026 19:07:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9051F0092B;
	Tue,  8 Dec 2026 19:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756823;
	bh=2sys9lTIlXa+he7+9IBOh7VPksa7e83pPgSDBISZFnQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j0zfugli6kvuKTVthK66ah2M1cLS9kI/wwtEBL+UETf6B3oMdu1Nnqqymm91X+8fA
	 XSUAVWAC88DP2xVOyy6EPAAJOM5JDUbRGELZZqEnd53/UrXHwtdIbpqsjPlMlK+n3w
	 vSrfObi5wfB8tM/7qPma3UoQyYdzAmJH2+XfN40p2TaY/skgAdsatRPP6BUvrwSaEZ
	 vS5nrkuIXjqyCTjQdC1Oou7jv9KFXqGRcWnz1XHHq9c1/cfnP/s+MNV/LmZTrxRcY6
	 m9HYQKd0T4y5OHelVNuhrFvdSp7BLkF3UZVuWYeZM8RMst7b6nvKmW/dIOts/FKHhr
	 8/jSDtEWw/tyQ==
Date: Tue, 8 Dec 2026 13:07:01 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
	Yong Wu <yong.wu@mediatek.com>, Conor Dooley <conor+dt@kernel.org>,
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: memory-controllers: mediatek,smi-larb:
 add mt6797
Message-ID: <179675682139.1894995.4265323508076647237.robh@kernel.org>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 20:11:46 +0200, Roman Vivchar wrote:
> Add compatible string for the mt6797 SMI LARB that is compatible with
> the mt8167.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml     | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


