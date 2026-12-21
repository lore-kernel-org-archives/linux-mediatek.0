Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A267606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dYNy0eji;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=m5u1/Ri2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NmFk3fYwO5tXRNXOe1NTXGzrZLfiSJFcmUwFjlzGxsk=; b=dYNy0eji27dVyJ
	LAfAiM3xyEOYPjBrFwbv6Xzzupkj5UQijLppm8+wo8mDb42zLaKlC1xmuJHf3H0Di7hXc/XeQ+GaB
	4FO05gsLEFreBTAFcFlR752IYMPY0eo/qpr7Gv4yUoyfyMS3Y0BiKntIQiT/vCMcK8A/Es7AfFEXj
	gmqACHWDN6HhZGxNIbBE1BfhpxyahLt1J+/5RGzTCa+rSDGAhwOPKrl820KdR4a5bsH06J1jGb6LB
	oE2HguynNy2LcRRUqXxeDq7mTOqYS/mQCUDu29Cg82Cdco01QNTyLjY5cbHha1QgkVGxtXcFmx9Fk
	xLl+ZWT14Ymt2DU+qNLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbid-00000007qsE-3F72;
	Mon, 21 Dec 2026 11:38:20 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbiQ-00000007qmd-47iH;
	Mon, 21 Dec 2026 11:38:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853085;
	bh=DxtDG378rtGPL6IbOE0zFVO7t9zZH59uE/VvLx3GPzc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=m5u1/Ri2F8fogiTO03+h2YdQZvfyiDCAhhWLlyiFjI5bNA8zwynzau84P4mCDz06l
	 0btuWo2ksl2ck8wwwpn8Cr6ZH0OsZvj2OEUmJwazrtl1zxBIknEcA0pJeBflMrXHLR
	 XYUpbdaYnIVsavHtWFafyuzc4SldbykVjdCKSERBmFZpl+aF9L4VlZRHxG1Lx9Ly6d
	 PXD1rstJ/En5ZWrpic54ahCTg19sZVQ2vNIRzSZg55AbpSvB8JkxWHXjE/keIAuy/t
	 Z6/wB8teRJIiYJu+kYeNn1cmE8qXsYOnrKAHU49Kq0zOZYXwTgb7a64Ra64ILHYtpN
	 AsNj1khkCtZmw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8B1BD17E0EE1;
	Mon, 21 Dec 2026 12:38:04 +0100 (CET)
Message-ID: <41eea74e-557a-4414-b1e3-8004d0a8de9a@collabora.com>
Date: Mon, 21 Dec 2026 12:38:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033807_199832_2C53A295 
X-CRM114-Status: GOOD (  11.49  )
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
> Add a compatible string for the mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> ---
>   Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> index 9f073d0c28ef..1b0305feaa76 100644
> --- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> @@ -19,6 +19,7 @@ properties:
>     compatible:
>       items:
>         - enum:
> +          - mediatek,mt6768-scpsys
>             - mediatek,mt6795-scpsys
>             - mediatek,mt6893-scpsys
>             - mediatek,mt8167-scpsys
> 

