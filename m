Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BB4606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 09:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uxK0Gp6H;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FeEqwwZf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IbRsEtoT77xCxCWLDSflhT7XYbXF+YWFygzvC4zulGM=; b=uxK0Gp6HqOQf0fPdtr6zaswgCO
	Eb45UykeuAOlpqiaUCFByoVav14mjuGiTLZZBYt1ZWkaOUjrODFSbJ6DdocQJ1/KIi/HcavkYQRO/
	aAAPMBNuMGCqGKo+7yQZ79WX+iM+FIQQ7MfqL71UmBMpWLnZ9DUtfPm87AoD2RlZigUX1wSbxH2CQ
	OlyL5leGGT0KOIRHBuDGQEPRLhLeY7pu/aCvvP/Px029zo9XwztLHIXMY1Tv/B1ix6YTfKFjdBCds
	48eFCyIMl141Mp9iKuvYz1IbF5sIluh4rYw8s7CuzoJzlRNLR4IXRvvz/mTKp6BG99q+mFsJQHTwS
	sorZDGQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlkg-0000000DFnw-0Xqh;
	Wed, 16 Dec 2026 09:56:50 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlkc-0000000DFlT-3GgM
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 09:56:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C572A143D
	for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 01:56:41 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 400F63F86F
	for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 01:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797415004; bh=fX1cKoGiKiWZ8mVpzIhlWTMtszZxUgONZWBx2tH77Rw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FeEqwwZfnBf/uo6/qj+gf0zzehb6jfbe4zmJuOSm/V1/q4nxPxi6ltqYgC5qSkZQv
	 F8lL0YvhV0C7BR29d38CRF6BvMl9xUdv9jaUOEQQTb7Ymj/cOJWlnP4trZeZi2fZ1J
	 Z9SFEhlyO9I+1eW4GoheOpt5yQSuA69SchWpTaRg=
Date: Wed, 16 Dec 2026 09:56:12 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: venkat.yadlapati@yahoo.com
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>, dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
Message-ID: <ayJgPCNbij_Oc1k4@e142607>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015646_897888_45D3EB4A 
X-CRM114-Status: GOOD (  15.43  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:38PM +0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
> and frequency are managed by the GPUEB firmware like on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..be2512873c0d 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - mediatek,mt6983-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -127,7 +128,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: mediatek,mt8196-mali
> +            enum:
> +              - mediatek,mt6983-mali
> +              - mediatek,mt8196-mali
>      then:
>        properties:
>          mali-supply: false
> 
> -- 
> 2.56.1
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯

