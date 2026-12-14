Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D699D606A33A
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sj6dK6ME;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=draS6FNm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; b=sj6dK6MEPMgsxhmLPzlCPRhf9I
	7ZH8M4jsqRKlsK4FuNABimgcBE1C4+YIVpXJBM3e3JLj4aCNdtuQh70mREIbBjP5K3LQnRpsYirj9
	cpRl/QZVQUAHeqOhoNy0RUWEywprcInJKo1Q18ZB+eJjjzSZ96jM2N11EH7GarG8rUE0sVnALRyuT
	Y3B5F4aRJv2kapzcCJSvzNlnQVxzjbCz4WkEdj/zunQDQgsCksGOS5cy9gfeSWURZWCZg9gAkvYtW
	O/9TE3kaNUjQ+38VE+dFk8Sbx/LbDqX3bxrqKkwnimx9AJpkYGArPJ30UgHpSZWgEE5qWs5ywNr5H
	MJDW2Zaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pv-00000007bUM-25pV;
	Mon, 14 Dec 2026 13:11:27 +0000
Received: from sender5-op-o14.zoho.com ([165.173.182.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pm-00000007bMd-0d8p;
	Mon, 14 Dec 2026 13:11:19 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797253854; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bh24HRmW45wnpQFECn8tlr9EE2CnPvAMhsMBwxJwQ2B03cWgOi+LnPUnng4E7EgBcLFc2MnaShuRgVjl2htmJkyN4HJYYYfuhNYQzc7p4kCgQiO7K10m19kjW4WVvmSJbXFT27GBDhQhCaIxHabbuCY+HpNrsOT36YLHdAJdd9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797253854; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; 
	b=mil0OasMTd7YXK3sqyF9Dnt92xLvE1JDdmEGORVtTETB2Nha+PSkRXReEwy9AhYUwhOIDFKRHwlz6Rw1xODJ+tWYa2NlgnuY+kSOYpx9FSx/shHSCmXlIIuxRGoOCtFHFfY1vjJhr1dpsB8G+yP1SHZ42I20ikq7/1rpANUQqjs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=draS6FNmFcUA04yqJbpFIu+5R58KjFrHhPLkMY5fUbodvG5hGNNsCOGyyBhgCjn4KtucWjzpftYjFqYZm5n+oSChzPVA8F4x5u6PP0MRzL+PzZizpdrsOUiYF2HL0d4Jx64yLB5qhp4ArdUsqVSzvDI70IPNT6kNA9F0CkuhZN8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797253850958616.3059084884214;
	Mon, 14 Dec 2026 05:10:50 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 venkat.yadlapati@yahoo.com
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 2/6] dt-bindings: mailbox: mediatek,mt8196-gpueb-mbox: Add MT6983
Date: Mon, 14 Dec 2026 14:10:41 +0100
Message-ID: <5xepFrPMRTCs9RgiIAzyUw@collabora.com>
In-Reply-To: <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051118_248345_144073C1 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, 13 December 2026 09:34:39 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the GPUEB mailbox of the MT6983 (Dimensity 9000). The GPUEB is
> never powered down on this SoC, and its mailbox has no clock to manage: only
> require the clock on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml      | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> index ab5b780cb83a..a36780a769d8 100644
> --- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> @@ -12,6 +12,7 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - mediatek,mt6983-gpueb-mbox
>        - mediatek,mt8196-gpueb-mbox
>  
>    reg:
> @@ -41,10 +42,22 @@ required:
>    - compatible
>    - reg
>    - reg-names
> -  - clocks
>    - interrupts
>    - "#mbox-cells"
>  
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: mediatek,mt8196-gpueb-mbox
> +    then:
> +      required:
> +        - clocks
> +    else:
> +      properties:
> +        clocks: false
> +
>  additionalProperties: false
>  
>  examples:
> 
> 

Complete nonsense as per review on driver patch




