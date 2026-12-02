Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7E6606A33B
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 16:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=luZ7RKY8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZCrCsD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BKbNUedFEi+WoG6LH18AGWB0tUxfYWF4umX0ip6BjJM=; b=luZ7RKY8eCcp2Z8nRXEeNYoYXi
	/NREj8T6WupQjerMOKPVOf8rdmYtQIIQuAFZuF5ST4zc95Y+NnVoLRersOphQYNEvG69ueb09L2pu
	GkwVaqf5C+n6qz4r7+XPX3WCbFIwONWsfsat24KUZC7I9Pq5+IUxqkO5/u61uDJWCT/OquUWs8utT
	EULPhuoh8KElISJc5XeR0Opqlgy4saK3FE1bfyc0szd9tWHtOtSqeZcW3mwbNwSjNFL+oSFj0fQHd
	Tnf+G3rqMvZsa+eBf9YC0OQkCnrffSZ++fB26U5KZq9sw7sUHI3UJnZAZJhW/d2u2UfMXW0mdPojh
	vS51ghbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUO-0000000CGHR-1KYF;
	Wed, 02 Dec 2026 16:47:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUM-0000000CGFu-456r;
	Wed, 02 Dec 2026 16:47:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A37262913;
	Wed,  2 Dec 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796230046;
	b=Cu4wRPxbyS/bEVBNDV6u7PWi/+fp5nBNMSSgSd1AdHUPo93cMM8ZJW4MleeBKV4FM2C/
	 gR/SisJoRQKRzRCjdoEKZHLRqByWiPGPpUzgeb/au9kGGQU+R90IzBC0P2j2ThGiU81qB
	 znkcmaQJy2dBfnmdhcNu3Obkhg227+drE2HcrV6BpfTPO078pjqF0o/gitfxJw2kHjkRV
	 ZxE+9g+Cy4fjHqPTmqAZvlQaxFw9261Wjj8rwZFzkV2Dazte1zWhzODo7UsP18Z2dVT0w
	 sfoo6JcdatyEKJsarVkPxpBGdnqqI1YlCo53cothOsAJeA7XF4OhY09QiZMTLg352ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230046;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BKbNUedFEi+WoG6LH18AGWB0tUxfYWF4umX0ip6BjJM=;
	b=C6318ARERMMkkiQ/S6C9sck7mrYIalxxMvfo6I4eSGMGUQHPOsCu7jCpIAsJCPULalsW
	 eW8okma2K099UePZMYxx+xfld9XBgrexhUph5Lya5fl+0aY7YbjIqK5/ZsNDzQO7EHdsK
	 d5Hw2Ziz+B2cQOEUhcUHa5/zek7KfHiPWrkDYlbYJyeGvqhOl2OOGxJ+AGUFyoDZ2Zw8E
	 Kk2HDg8DBSUg0U8uXu8S/ol54JHG8wpGCBA1U5jreCajyt6JrBWtKNknsPgqVUB/Cn3m2
	 Tav1pAT//YcZF9OdReOnrMQ0CUZ7VrlT/ZrAqeBx4cXCkhaPznQIk360fsNFx4cHYVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B55521F00899;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230046;
	bh=BKbNUedFEi+WoG6LH18AGWB0tUxfYWF4umX0ip6BjJM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bZCrCsD3Qe5zBJrnznL42GaSnsvAovxflgEARNBjIK36kKwODe8b4XrJf151XB0su
	 7/L1vgZvHHNG6K7ESlMSy4g6JuhK1F7OdtIlJr4bA2VAQNdTPrvoPxCa5reJSJuXhQ
	 Wq1qhMQnBynIv/+v9yjh4Kp0WjSgXBMtHdsnxYbbV79SK3zkEUb3lc5GUFSLAAUSiC
	 deEP97KDaGtbvJSkWa+98HTEn/TkYv3VsOPlfXv8wEYUWupukWgpFTejHQksnbFWlF
	 Dd0vy1ec2pSpT+QIcJqt4ba4UUhgxL3lnhhn8Zq4Ll4E/nSbhakKvENiLQ8fXC4VDw
	 Gh2Q5JOBVeImg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6A574F520;
	Wed,  2 Dec 2026 16:47:13 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/4] pinctrl: mediatek: Add pin configuration and EINT
 support for MT6797
Date: Wed, 02 Dec 2026 16:46:58 +0000
Message-Id: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtoamnQq4iLJv3VEZOGmViE0
 rub6ubBt3krKYShdG5WEiysPKcKe2goPMZ0h+Gpmrq2G2yNiWVwJ2cyp1DkZThmmRdEpKKmdb4
 fcfTWoqd6yIIbf373y/VvffsnQtmXtG1fWA8P6n8AAAA=
X-Change-ID: 20261202-mt6797-pinctrl-improvements-07b4ae3b11e4
To: Sean Wang <sean.wang@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230032; l=1753;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=5BhntKdIZjOxCvT1NGkUwhTi/7BUkUQJ//l0Aynwe1Y=;
 b=YXsmxslL9VzZyTwK/H1+qILmASL72B5bsiAv/oQD9MvpyGyzVi6tdQ7mIqwr+E3l6z2zlFpL9
 KNg+h7uMe1eBHGxuD0zmOLhzPP4QZiouOjEokJXBMUxepScyhmVib9M
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series completes the original MT6797 pinctrl driver submitted
back in 2018 from Linaro [1] by adding full support for pin configuration:
pull, drive strength, input enable, Schmitt trigger and slew rate, along
with External Interrupt (EINT) support.

Existing DTs that do not provide the "eint" register base and interrupts
are handled by Lee Jones' recently applied Paris fixes [2] [3].

The associated device tree updates (adding EINT registers and interrupt)
will be submitted in a later series that includes many fixups for the
existing MT6797 device tree.

This series has been tested on a 96boards Helio X20 development board.

Link: https://lore.kernel.org/linux-mediatek/20181107174844.5381-1-manivannan.sadhasivam@linaro.org [1]
Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-6-lee@kernel.org [2]
Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-5-lee@kernel.org [3]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (4):
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix MT6797 drive strengths
      pinctrl: mediatek: mt6797: Add pin configuration support
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Add EINT registers
      pinctrl: mediatek: mt6797: Add EINT support

 .../bindings/pinctrl/mediatek,mt6779-pinctrl.yaml  |   6 +-
 drivers/pinctrl/mediatek/pinctrl-mt6797.c          | 708 +++++++++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6797.h      | 951 +++++++++++----------
 3 files changed, 1230 insertions(+), 435 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-mt6797-pinctrl-improvements-07b4ae3b11e4

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>



