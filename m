Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9014606A6AD
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O7fT3ofH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/yxDotG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ldOkplWlhgxMt1OwCM7pL+fZKHKjWrJixmCyWCW3SU=; b=O7fT3ofH9fRoHGuUs2ZZW7OTOG
	gFRBKQ2LWwiWItbbEuoeKSAWDN4k8WgYLpq4nUPKT2nRIeFCScwlH4Oa1l8++nKOmbWrS15udxzbi
	x8bT/9gVbReNJWP6zsMiLApf0gY3GAuFnRcXLG+TONksRtfMGeKVg01lZNsXRNDjfX4XencsRL4tx
	DfVLsMmAE5sgbX723pCExdpufpIKzv6dAtbQPXHv0ArUY0GhjBguVmIAa4L0zj5TmJjMhbJ1m+eOw
	d0C5gHrej6JiEjnfSemQcxBXTLZ3khzT/uXuCQmFrt4hMWiZsIePR4DluEDz08A3SZgNMN3tLa2sd
	BnilzpNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeS-0000000Czyk-1b2i;
	Wed, 09 Dec 2026 18:44:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeQ-0000000Czsy-10eW;
	Wed, 09 Dec 2026 18:44:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD95660624;
	Wed,  9 Dec 2026 18:44:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4674C1F00A2D;
	Wed,  9 Dec 2026 18:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841865;
	bh=3ldOkplWlhgxMt1OwCM7pL+fZKHKjWrJixmCyWCW3SU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e/yxDotGn5zVXaNbGlIp3wMqqmEF7I4MJ40SqndX3KyDWZ8s5W6z2fhhraBoY2XeM
	 39vjr2vTO40N+bfmm1zam9NpGb5AXb7HPFAhDSlSs+EeLD5mKCxA/CFhxTzq2Zp0AH
	 Lwo4w6MXYuSDQ5oLTjZFsGXXkv6hgxuo3C4V9YPfsgYOtMd5TLtffkgh0v9MWHYLHM
	 pVRXJb8obDrvW0x7r1X+WDna5J7XnP1hqlw198KGDBBNK2jhzWu6I24vovo9WArtMj
	 474+9A8Z6FAZggwgsJLsOeRJMU8Mhs92SSxFAjUurdi8rDg9FgWmowZwKPes2QrDaN
	 UUJoMzeEzfpPg==
Subject: Re: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add
 ralink,rt2880-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:23 +0000
Message-ID: <179684186380.3148.16168775703565241183@kernel.org>
In-Reply-To: <20261205172152.3142989-11-hjf3108@gmail.com>
References: <20261205172152.3142989-11-hjf3108@gmail.com>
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

- [Low] dt-bindings: net: mediatek,net: omit wed-pcie/sram/infracfg bans
  on rt2880

--

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -445,7 +446,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: ralink,rt3883-eth
> +            enum:
> +              - ralink,rt2880-eth
> +              - ralink,rt3883-eth
>      then:
>        properties:
>          interrupts:

[Severity: Low]
The commit message says RT2880 has no ethsys syscon and no WED. This
block, which now also covers ralink,rt2880-eth, only disallows
mediatek,ethsys and mediatek,wed. It still allows mediatek,wed-pcie,
sram and mediatek,infracfg.

The MediaTek blocks in the same file reject these properties where
they don't apply. The mt2701/mt7623, mt7621, mt7622 and mt7629 blocks
all set sram: false and mediatek,wed-pcie: false. The SoCs without
MTK_INFRA set mediatek,infracfg: false.

The driver points the same way. In mtk_eth_soc.c, rt2880_data uses
RT3883_CAPS, which has neither MTK_SRAM nor MTK_INFRA, and it sets no
offload_version. So none of these three properties means anything on
RT2880. Leaving mediatek,wed-pcie allowed also contradicts the "no
WED" statement in the commit message.

None of this breaks valid RT2880 nodes. The problem is that
dtbs_check will accept an RT2880 node carrying any of these
MediaTek-only properties without complaint. The later rt3050 patch in
the series doesn't close the gap either.

The gap already exists for ralink,rt3883-eth and ralink,rt5350-eth.
Would you add the three false constraints to this block, either in
this patch or as a separate fix earlier in the series? Or is there a
reason they were left out for the Ralink parts?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

