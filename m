Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9BB6075F63
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kAKHt5Qu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWMDD2w9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=; b=kAKHt5QuOW6iBr4R059J99f4LS
	PN8vPq0z+dsSEJ1diO4kaeNVMf3sRgNLlP+/JvOPe/0cX0IFVEqTgYoM18Gma9dfm9dBxLsoqM9WW
	IveGmkcozTI1lo+olHfayB1Z3r1blNHqOlaAbbWxlu4KQl1nvqZQMPMwNJMv+8u6XVYkYJPmdeOHr
	8vN6+Al+8xBQr0oFuuEkbAd1bNUZycXQzqmIZrUHMY8TrxB8XYVBd2o+mL0Vp2EW2ClLC0zBeCgdy
	nX4akzwgZ2ysHDnFKWqrhlfwY84KWdSYa+BCt2PA2Oev2u6Lh89slYENYbN9z8p37FuMqnvzKlk4P
	0tNN357Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf26-00000004B4U-3RdH;
	Sun, 13 Dec 2026 08:34:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1V-00000004ABa-0IkJ;
	Sun, 13 Dec 2026 08:33:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C5A140761;
	Sun, 13 Dec 2026 08:33:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150816;
	b=xt9JrXnlXGOAH79FewFpca8uNGvFKznZL5MjB9edYsRJ21qxU73eGNr2aswv+1bmyCYR
	 O3vpduV9nhkuGkyscnPTFXCy6l4ydOzQfeVb/FZTnEHfGEwec2qNbbOwLWg9v4D5dnTpQ
	 RjTJd6LXdPQL+Hm12bMxvOFd/YBAky6Ls00OeUEwf8E/4hDJU4cd+0eyj/jCtT7VChiXA
	 Rp1koonZDzRpiDGnygSyXrLZDc9BUGdgJz9OXjE5wETl21jmpo3Ml9c8W7ZzrhBz6q/V/
	 kWju+EZjU5kB4qe+lV0RJMXiF9QB2KlbyxPmvU0XgJUVJIQZvw+wwRHR8LV+dSim9ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=;
	b=RVMZTc1Y9zpjEdkucHdMjKbgNtI3YjXnyQu8BODAtgX0vKWvjzFtarzjghEgqxyJQBLr
	 PmZNu81JY2CBh1gwzGURu/A/ZoTv4/xc5RMbZnacN6zgl3QaX12Cs7NlSPefMPwtS0T+8
	 VIybl1B+s7TiBEeTszmwBx8eAUkW++FqUeW8GrhthoBhKU/oRPfV5+sIs4V5+98viJpqc
	 VEcY0AGi0cUbenkRsMbWi+Zp1VVihGBiPYXHoIOcX0i5VPPp0u+Qm/HtFbW6sKDaJXUGa
	 abBs8V4WeselSjmZ9C4XblVXmxvcG9qjYJkKhgyqosrge+Il02Ec88YlscKAVyMIKdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1731B1F0157F;
	Sun, 13 Dec 2026 08:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150816;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CWMDD2w9lbXoavwSME7H0phpVTMcR2wWsbQZ9O7W9bB6prL/S9Sl5nXGItfgQGyZe
	 xHN2IL3qAooBkiHms4gf+1lUrnfG01BNuzgRSByJhOmO49sUgnia4BdhJFJjiIlMEc
	 8Xnylknb5pPGAjQjE3kHVIaEnZPL+07O51Q+CvgpmQOmaVC1OX8/qDLmlVNkcVWmG6
	 9GHU4I5a2BMOvz2GvPnHTbSzCWF8LdruHbgR12aRoDH9qcXFZVynL+W4RMXghJWbc+
	 cPuKJooIxykt69vo89Zzitp/asuNFhf7CIZq4571R9T9Sh50bNQIulanolA1Sq2/SP
	 FPdOrMtyRcRmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 982DC532C6;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:33 +0530
Subject: [PATCH 2/3] pinctrl: mediatek: eint: Size the instance tables by
 the highest index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pinctrl-v1-2-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150811; l=1418;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=c6ovbZRRW+/AAYDjfkDsw03l1pZ1t67hPZDfsDQa06g=;
 b=NNCpo73lsjl1okP+eOYeHVcLitL6xYmx9hO3qkUkvWZjfni8qAgcForL0EqiAsLvtaQaa8X/m
 k3ZolKETLBnCP8KdQlQrNanlpzhgc0UeVYxCfxHSVk4FqnP1Lg6ap6g
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mtk_eint_do_init() sizes the per-instance pin tables by counting the pins
of each EINT instance. That assumes the indices within an instance are
contiguous, which they are not on the MT6983: its instance 4 has eleven
pins, with indices up to 17. The pin_list entries of the highest indices
are then written past the end of their table.

Size each table by the highest index used in the instance instead. Nothing
changes on the SoCs whose indices are contiguous.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pinctrl/mediatek/mtk-eint.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/mediatek/mtk-eint.c b/drivers/pinctrl/mediatek/mtk-eint.c
index 1ee1ec309f38..18a9f3796ae9 100644
--- a/drivers/pinctrl/mediatek/mtk-eint.c
+++ b/drivers/pinctrl/mediatek/mtk-eint.c
@@ -557,7 +557,13 @@ int mtk_eint_do_init(struct mtk_eint *eint, struct mtk_eint_pin *eint_pin)
 			inst = eint->pins[i].instance;
 			if (inst >= eint->nbase)
 				continue;
-			eint->base_pin_num[inst]++;
+			/*
+			 * The indices within an instance are not necessarily
+			 * contiguous, size the per-instance tables by the
+			 * highest one.
+			 */
+			eint->base_pin_num[inst] = max_t(u16, eint->base_pin_num[inst],
+							 eint->pins[i].index + 1);
 		}
 	} else {
 		size = eint->hw->ap_num * sizeof(struct mtk_eint_pin);

-- 
2.56.1



