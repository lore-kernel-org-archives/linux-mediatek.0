Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BAB606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sIUH8V0C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIESdciN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=; b=sIUH8V0Cf6FPvS6ZcKHrX7haBC
	zbut27BINH/kUoy/ExwBO3ZvNXfTHWS6k+pqxZ/NdU93YSsCEJBbXl8rpjeo0trL9Aj1zduYgHsFj
	uWPCytqtkLLD3uPmKz970FyBsjLrH8dxI9I+ctFgztsB8udc7d6UEHmi5io1RvrOXCgXUjZDLQuh+
	rkxSvkCbeOtvlg6gf0RXf9Hr5sQYnqsrVgBTbUGDc/lrk+6CwJARM96Dv2LJRFHnRgbrzvZ8lVAnO
	wJfkNulrz98CI6hwyizXFHaoaeiaGbEJWx3kD2JjlSVlfaFw7QNzNEOW6iVakhWWgKAcTxrGjr6p4
	B9R/Zh3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf7J-00000004JRM-2EHd;
	Sun, 13 Dec 2026 08:39:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2y-00000004CWx-0583;
	Sun, 13 Dec 2026 08:35:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DF2C61857;
	Sun, 13 Dec 2026 08:35:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150907;
	b=Zgvatr2tEZk9MyckoaGkrjds6huy/RaecxkSbs843xHJg7VsamU+tqUYbeMYldyaOZEX
	 6fIk6ubQBqXaAN1dLLzKMIHsjGFBk9LAENAT25kHgLaVgLeosoZHpyWWjys9ET3DEqgJV
	 EZsBCogk5ED9Gd5HX2A6eEesoSNY/5XOHZkQcG74NvLu3Zi4KoyDqM+aNPa3E79zE6YL2
	 c71eRmGS8lNQfmECHNbu+76V8/TadP1hwiX3wx+KyAWGZRc2N9lKcX2Jrsb2u9YfL3u20
	 +XEhDBI7p3RBeO7EleEACrkYtrGjDSMyG28vAfWMri4F0F3yiziSlOx/4bxbLlzEWcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150907;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=;
	b=I+aXxplH1IAJAGNezeYrav8QB1VkPstPnncWDi0prIrxF4ScnxOM4EfIQ9VU3XhRZduf
	 6S3susGYivgMamL5eur4qHfxWmwCnfj/xDBLyfKHp9VkH4Sp+rW5HPhxab0KtO9nQ+DAU
	 Yykpuf/Z70jegu/UzVGHin7p4cyhBDYeChJLp51EOaJUUhy5fi5uRLY+onKSoULsbdQkO
	 DSIRNK9DibholUqAd9AJkxc+gy/eTWBNhF95JDcq6DtWQX3/kGkpao1KphcfUblrxSNhQ
	 kd/nSxwuz4WtSEchMZW+jjqgfhYA/NrC8oOy0PmsIfaxkUtwva/tOtWSlckU1HyX+1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76E411F01803;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150907;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LIESdciNWM5lzT71AxFUnNM1ixpLCoJwj0tehLyCcJDHWh/q7yEs2tEon2W2QJHQf
	 X0UJjfOhQ4zSGoKlqIj4eFEP35PJUxmrHc8aBKmdIDZeZ++kxnypz9BH4568VzyRVP
	 Eju1lknwZqKZ+n6iBrp9j2HgF1et1WyLHJdNEqGACFuRwMaayfdQpHl/yRruuENpWT
	 r73qCPbqNAx2b3xR3ohYmBlV1y7ath1iEjzAY4vnpLRGBIvS9pTUAR5/05veJp5MuI
	 8YQlel34ve5iGSqX/AxJY+kQhDuo29k8CyoRB0xeZWBQZnCCcGUQNSf/yUflOWZ7Ak
	 jj9JfZuok0PUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0576D53279;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
Date: Sun, 13 Dec 2026 14:04:58 +0530
Message-Id: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQqAMBBE0atIrw1kAAleRVy0sdUWHEhUhJC7G
 3X5oOpHCOSZAtRFBE8XB97WDFUW4CZcRxLcZ4OWulJaGYHvXDhcyKOQaE2nejtIspAvu6eB7y/
 XtL/D2c3kjrcBKT37o9xpcAAAAA==
X-Change-ID: 20261213-aries-camera-0a83b1d8f0e8
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=2196;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=GK6KiUGUiihhX4rwcy6F9NN9jc8BxDvEYkW1ljgLJ4c=;
 b=7AaOQghcYZhVyIoDccC+KjF8hhFyMGRa3KaYe2am/sIyObH3YC7sHta3gmC4FsMO8Wxoo3qIb
 38KZ2Eia8CtA1YGNSvhMoO8+sLGS7NAi+M0/WyNKJs6XtLVPoy4eYsR
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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

Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
flash of the OnePlus Pad. The image signal processor isn't used.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: leds: Add Awinic AW36515
      leds: flash: Add Awinic AW36515
      dt-bindings: media: i2c: Add SK Hynix HI1336
      media: i2c: Add SK Hynix HI1336
      dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
      media: mediatek: Add MT6983 raw camera capture

 .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
 .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
 .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
 .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
 MAINTAINERS                                        |   22 +
 drivers/leds/flash/Kconfig                         |   14 +
 drivers/leds/flash/Makefile                        |    1 +
 drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
 drivers/media/i2c/Kconfig                          |   11 +
 drivers/media/i2c/Makefile                         |    1 +
 drivers/media/i2c/hi1336-regs.h                    | 1026 +++++++++++++++++++
 drivers/media/i2c/hi1336.c                         |  470 +++++++++
 drivers/media/platform/mediatek/Kconfig            |    1 +
 drivers/media/platform/mediatek/Makefile           |    1 +
 drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
 drivers/media/platform/mediatek/isp7/Makefile      |    3 +
 .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++++++++
 .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
 drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
 19 files changed, 3706 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-camera-0a83b1d8f0e8

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



