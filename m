Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509F6606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOQSIFVF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LatHelMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S9xN1L7xwEJnfyBoc6uOQwNiDUIumjzUWQOxDKR3zWE=; b=nOQSIFVFhO64/mB1dV8B5kr0Kj
	CdsR/t1QoKiGzQPs02vOHPXTkGEj6rlfLvymwE5azQHPHZRk0TTRkZALFKOpSDlC0NV9vB+G+tvOh
	hHlJYoKxrgzg96x0m4IGf4LNMYrsbdLwTi9oRaSnkCypdqwxEoa7++yj0/K1EAp7Z8Lm+YB8Ap7XK
	637iQ77+YJxKzC3Ab6PuAfZopjouAQZdMFr8ezH3wPVEzaUz+pmnItxVC3EDDz+xSYmr2ncEeVbgo
	jVrt0NSsGqA6vTgiFO2yZGa9OQ12q9Ms4kMW0EYJRQUgBP8EAmK82gsKPxh7aZnkM+nKn6z5HBMLF
	eKd5g/BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMei-0000000D0KQ-3hjt;
	Wed, 09 Dec 2026 18:44:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeT-0000000D00X-0mVu;
	Wed, 09 Dec 2026 18:44:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7FEB41916;
	Wed,  9 Dec 2026 18:44:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE631F00A04;
	Wed,  9 Dec 2026 18:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841868;
	bh=S9xN1L7xwEJnfyBoc6uOQwNiDUIumjzUWQOxDKR3zWE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LatHelMnpMnl7mQ09wddRtt1Oys7Ca/sQ+Ab/DSbZ9putq8OU044YDix1gkbgtjUj
	 Vc4Z3cmstDKvvky0/Opbo5ImY+F1A0DR+U+Pv5q7TqpMeKgq4lQW25szgKS1lqcYJT
	 lpN6l2S3jhoueWGCSYLntidU+1ymWhozikAFZRvp+vDA1b3oQ0nve12PSCwCH778+E
	 lZc7DBchQT2Rl0Eeg3dy2Kg9MAqBgmFBhfBPxOKsYzznSjELY/VOAYdRa8IqSIp/DZ
	 oZR2xWTXcHkPtpjp9FwhOfc2px4JBbzNOBc+iYVI11PGPJ22xDlfxkvbeA2t99Ns1S
	 aQXP0MDYsOhLQ==
Subject: Re: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add
 ralink,rt3050-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:27 +0000
Message-ID: <179684186722.3148.6943207178851248924@kernel.org>
In-Reply-To: <20261205172152.3142989-13-hjf3108@gmail.com>
References: <20261205172152.3142989-13-hjf3108@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] dt-bindings: net: mediatek,net: ralink block allows sram,
  infracfg, wed-pcie

--

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -448,6 +449,7 @@ allOf:
>            contains:
>              enum:
>                - ralink,rt2880-eth
> +              - ralink,rt3050-eth
>                - ralink,rt3883-eth
>      then:
>        properties:

[Severity: Low]
With ralink,rt3050-eth added to this block, the then: branch only
forbids mediatek,ethsys and mediatek,wed. Nothing here, and none of
the else: branches elsewhere in mediatek,net.yaml, rejects sram,
mediatek,infracfg or mediatek,wed-pcie. A ralink,rt3050-eth node
that wrongly carries any of them will therefore pass dtbs_check.

The MediaTek blocks for SoCs without that hardware (mt2701, mt7623,
mt7621, mt7622 and so on) set these properties to false explicitly.
Your commit message says RT305x has no WED. The rt3050_data added
later in the series uses RT305X_CAPS, which has no MTK_SRAM and no
MTK_INFRA, and offload_version is 0.

Should this block also have sram: false, mediatek,infracfg: false
and mediatek,wed-pcie: false, to match the rest of the binding?
That would also tighten rt2880, rt3883 and rt5350. Would it fit
better in the earlier rt5350 constraints fix than in this patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

