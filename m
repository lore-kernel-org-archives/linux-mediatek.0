Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CA0606A333
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 07:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XADCMtlb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5BrXUsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l8rKz1UCuENMHbZ04l53om1WoHzRyROeLOfi1qbxbSs=; b=XADCMtlbhIf+YzJIscam0WwAAg
	azC76tGjBahYOcF1ocswKmnx1nMOhV0u21DC7PFz3z5DQCMzHXGAp5tASuXvMWI/5Do+COwxr/U2t
	KI3JgVa9IUx9jXlGGF6f6+E/aDjar5JtvA11cDAK+tJ5AKUAip3V7oWotEw2T9RDax2i9WZyddGJR
	u1N10JExZBbtU+bOYlq/wR9rNK443dZ6h+m7qH712v/TyTw76AiCIpdtvpDsIoH8CuQ/9+JwN4yxA
	rWYmevxuKGZEkOTNB+cyZPduV/gP/sVHjhNKlGanP/M+I8c3rRXM1ErldB/BQy59B6rWyqF5jQerj
	Cwmwfw5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBgc-00000005p5X-2UQE;
	Sun, 20 Dec 2026 07:50:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBga-00000005p51-2uwG;
	Sun, 20 Dec 2026 07:50:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F196B42BB1;
	Sun, 20 Dec 2026 07:50:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E511F000D9;
	Sun, 20 Dec 2026 07:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753027;
	bh=l8rKz1UCuENMHbZ04l53om1WoHzRyROeLOfi1qbxbSs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q5BrXUsPvaYBaaRxg5TvZDqv/PNULoJRf6cHkYVxuHmKchzlV1Qi8lCCSUBH2pKN4
	 VS1T66w5ydAIkxkVcaYFX8swdG4nZjkd2jDYEHZw4isJrYzEBne55RRet/wykLHytc
	 38VROn/F+3xQ/iapMiBVeie6Ep+NZzULAdV52pGneG7uyA5zItADZ9241UCM6jiz6o
	 FAIXIhi9LwUs0u1ZWnMEyMqbbb3jqQXRhRnXrHy6XJl6c+1+oy2JSe1nI7okapxRTE
	 H31n0ZgxZK/g/OpdiYTIAakKZlaVsEPwkbtGtHK9KU62icyXecYjRQGaa1uS6aMt2W
	 0ypKDJLmD8XmQ==
Subject: Re: [PATCH net-next v8 2/7] net: phy: mediatek: move MTK GE SoC
 registers define to dedicated header
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:26 +0000
Message-ID: <179775302631.3147.11572213343308152364@kernel.org>
In-Reply-To: <20261216065812.1788737-3-ansuelsmth@gmail.com>
References: <20261216065812.1788737-3-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new shared header drivers/net/phy/mediatek/mtk-ge-soc.h
  includes the wrong header.
- [Low] net: phy: mediatek: mtk-ge-soc.h narrows SPDX license from
  GPL-2.0+ to GPL-2.0

--

net: phy: mediatek: move MTK GE SoC registers define to dedicated header

This commit moves the MTK GE SoC register defines and calibration enums
out of mtk-ge-soc.c into a new header, mtk-ge-soc.h. This prepares for
Software Calibration support on the Airoha PHY, which will share the
same defines.

> diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.h b/drivers/net/phy/mediatek/mtk-ge-soc.h
> new file mode 100644
> index 0000000000000..008efd148a2c7
> --- /dev/null
> +++ b/drivers/net/phy/mediatek/mtk-ge-soc.h
> @@ -0,0 +1,357 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +#ifndef _MTK_GE_SOC_H_
> +#define _MTK_GE_SOC_H_
> +
> +#include <linux/bitfield.h>

[Severity: Low]
Is the license change here intentional?

Everything in this new header is moved verbatim out of mtk-ge-soc.c.
That covers the MTK_GPHY_ID_* values, the Token Ring and MDIO_MMD_VEND1
register and mask defines, and the NO_PAIR, calibration_mode, CAL_ITEM
and CAL_MODE enums. mtk-ge-soc.c carries GPL-2.0+ on its first line,
but the new header declares GPL-2.0.

GPL-2.0 is the GPL-2.0-only identifier. As written, this patch narrows
the license of about 340 lines of existing code from GPL-2.0-or-later to
GPL-2.0-only. The commit message doesn't mention it.

This has no runtime effect. Relicensing other contributors' code isn't
something a code-move patch should do silently, though. The later
airoha-ge-soc.c in this series, which will include this header, is also
GPL-2.0+.

Could the header keep the original GPL-2.0+ identifier so the moved
code stays under the license it already had? If the narrowing is
intended, it should be called out and justified in the commit message.

[Severity: Low]
This isn't a bug, but should this header include <linux/bits.h> instead
of, or as well as, <linux/bitfield.h>?

Nothing in mtk-ge-soc.h uses FIELD_PREP(), FIELD_GET() or any other
bitfield.h macro. Every mask in it is built from GENMASK() and BIT(),
and those come from <linux/bits.h>.

<linux/bitfield.h> doesn't pull in bits.h directly. Its own usage example
lists both includes:

include/linux/bitfield.h:
 *  #include <linux/bitfield.h>
 *  #include <linux/bits.h>

The commit message says the header is meant to be shared by multiple
source files. Each of those files would then get GENMASK() and BIT() only
through whatever it included before this header.

The current users include <linux/phy.h> and "mtk.h" first, so this builds
fine today.

> +
> +#define MTK_GPHY_ID_MT7981			0x03a29461
> +#define MTK_GPHY_ID_MT7988			0x03a29481

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com

