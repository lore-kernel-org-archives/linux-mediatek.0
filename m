Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBEA606A6A2
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bzX0FIi0;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TtT1TFJc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tPMhwaxQtkGJi2XVyZV+uyxMrP4fDdH9qb7irbE4fRo=; b=bzX0FIi01rs3aL
	mJce8a6DzmVdLoyCGy0XYdPg+8nDy7rdzk7/UfhaThdRMGLY12e+RYovoJNf2YjveyjVC9fYO21e2
	x/4Yd96tgekpQuUcpgdMyP4ReYcdGR/+cdQ6u5VnjIncuGbwaC41+cZSaMcLfRslKSZubaGL+8frl
	LIb2B+M08miNT/LMy8cPVtD0n/5BNCUpd6fJZofTnbrBeGXabYZp5eOruceRdnktaNwlOB7zuptgZ
	iXvQGzhNnG/ygaeEV2WFu0MEJsfhv7UBAiilHj62kVjjHtUhP3DNxL/zyY1kh8mLrryZSTm3seFjK
	HRK7U3AA8vxufHwzzeEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbiR-00000007qnL-0ElC;
	Mon, 21 Dec 2026 11:38:07 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbiN-00000007qla-0Vkd;
	Mon, 21 Dec 2026 11:38:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853080;
	bh=A3MK4RoCPPdrC/NtHfQspk2c5D3XwegE0ddbU/Fj+8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TtT1TFJc/8YmRmGxeka1khCsaRIYYAzcowQIiszPL8K6wmZrbGGXH5nbjONVXABD3
	 FYBtlDFcW63qFhZswZuATw364j2P+So6CsLJjh47OyTWfunrD/NOtKlUYSVy/Tv9qF
	 le41ZRtQYvIkL+5NrliZl2atwbS4N+9G4KQPFCAJTZLdNijt601xhtdnqOKJ2x5RXn
	 5sbOmfRB5CJbPKnOi7+0DBHbWySVZ9BXxqZENG6S8V4yGU7by6QIfUDPvokTuuxs2/
	 Jmpmu3dzDEqbYVV5bHgpsyQn/VcdFX+N7yDAwi2yS8aiMtNcYM24emqlK1JR1Qie66
	 NlhWC76HVzTCw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 48EFE17E0E6F;
	Mon, 21 Dec 2026 12:38:00 +0100 (CET)
Message-ID: <ac203085-0f0f-41c6-ae33-1bc187367340@collabora.com>
Date: Mon, 21 Dec 2026 12:37:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033803_338212_E9453E92 
X-CRM114-Status: GOOD (  14.72  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string and binding header for mt6768 power domains.
> 
> While here, convert mt8183 to explicit schema with INFRACFG and
> SMI_COMMON access-controllers order and group with mt6768.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Lovely!

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> ---
>   .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
>   .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
>   2 files changed, 33 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> index d03e4a925163..182037331dee 100644
> --- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> +++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> @@ -24,6 +24,7 @@ properties:
>     compatible:
>       enum:
>         - mediatek,mt6735-power-controller
> +      - mediatek,mt6768-power-controller
>         - mediatek,mt6795-power-controller
>         - mediatek,mt6858-power-controller
>         - mediatek,mt6893-power-controller
> @@ -158,6 +159,20 @@ required:
>     - compatible
>   
>   allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt6768-power-controller
> +              - mediatek,mt8183-power-controller
> +    then:
> +      properties:
> +        access-controllers:
> +          items:
> +            - description: handle to INFRACFG register block
> +            - description: handle to SMI_COMMON register block
> +
>     - if:
>         properties:
>           compatible:
> @@ -180,7 +195,6 @@ allOf:
>           compatible:
>             contains:
>               enum:
> -              - mediatek,mt8183-power-controller
>                 - mediatek,mt8196-power-controller
>       then:
>         properties:
> diff --git a/include/dt-bindings/power/mediatek,mt6768-power-controller.h b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
> new file mode 100644
> index 000000000000..3dd89154c496
> --- /dev/null
> +++ b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
> @@ -0,0 +1,18 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +#ifndef _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
> +#define _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
> +
> +#define MT6768_POWER_DOMAIN_MD1		0
> +#define MT6768_POWER_DOMAIN_CONN	1
> +#define MT6768_POWER_DOMAIN_MM		2
> +#define MT6768_POWER_DOMAIN_ISP		3
> +#define MT6768_POWER_DOMAIN_CAM		4
> +#define MT6768_POWER_DOMAIN_VDEC	5
> +#define MT6768_POWER_DOMAIN_VENC	6
> +#define MT6768_POWER_DOMAIN_MFG		7
> +#define MT6768_POWER_DOMAIN_MFG_CORE0	8
> +#define MT6768_POWER_DOMAIN_MFG_CORE1	9
> +#define MT6768_POWER_DOMAIN_MFG_ASYNC	10
> +
> +#endif
> 

