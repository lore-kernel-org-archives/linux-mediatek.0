Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29055606A338
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wJyRCy0;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qz1b84Rp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p7hBBogKRFxMmx5xF4XfoDy5oFqXjcW36ulfeXH7o7I=; b=4wJyRCy0Si53pteihaeaZMN4va
	aiEOiqS0Jwv0Dy8n9qzxZo+epDJQAfYoS4RxF/9BmWP1eGOO7kK5nl0CiRuthgxFLDxZjOAkQasah
	tIyLXvvutg9Y67BXWn3S0mVaIqH6cZsPlbZFZKRrNXgR2gvhTrx1XQUT/xP0+saE+ASGJmUY7sRI4
	mwj/Pn+o7/KU1oi5h0Lq5NgTXmL0TEKZUkDng/BNdujy9uCXMABNsm2jP5yzMREMPNUYdGcv1i6Nt
	goHW4SbHLMHct/l/N3LriLwb4o8SjFM4xD6/MOqrUicMqsV963xvfwTFgAODzqMAQRrw4fPmc51wG
	WoSA48kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7w7-0000000EyUh-2y4O;
	Thu, 03 Dec 2026 14:37:27 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7w4-0000000EySt-2t13;
	Thu, 03 Dec 2026 14:37:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796308642;
	bh=CFzdHNdGEhk+7l04sTtj7tbhH/wyAl4Mfijm0tFgGLQ=;
	h=From:Subject:Date:To:Cc:From;
	b=qz1b84RppvEYKeI7cx8pt4DZDlCEiFS2TfTGsF7Tvf1n7V6jfDf/CwWg232tB1Xbe
	 yyRAfg5egvIMWRYxEABSxz5D7/z+y7BjnlwasmVg7AkMVZRsXkEhWx7RCbPtU4hxVG
	 HVBGt/c5ZXxHwCnRQjli7wIpD0KJJu/1jpYhz7cuhh0444eU9dH/fYxNO99bPiaEr9
	 cPiIE2yZyH/ducmoJN7libQmx1dO/AU1GOH5lSKXDk9MC3OXE2rWYavhZamlY/zWoR
	 vQpDUg+9YUnHAbMmt/af7rUkQ34FcgUHqg9+6yQWVEUpKdAe3jT0AiMmntNXkcHx09
	 1i/wgFeve7BHw==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9862B17E0657;
	Thu, 03 Dec 2026 15:37:21 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet
 domains
Date: Thu, 03 Dec 2026 15:37:10 +0100
Message-Id: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB1IUhT1KuIiJtN2CvkhiVIQ7
 25sl9/ivQMyJaYMU3NAop0zB18h2wbMW/sXIdtqUEL1UokHujLIsUdPBaOzwWn2qI0Vg9WrIdl
 BLWOiJ39/13n5O2/rh0y5V3CeFy81IyN3AAAA
X-Change-ID: 20261203-mt8196-net-pmdomain-acd08dabce15
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, kernel@collabora.com, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=725;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=CFzdHNdGEhk+7l04sTtj7tbhH/wyAl4Mfijm0tFgGLQ=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEX6g6pcPd2aGaQjqMkdeaXPHePmm2hqa/LlyI
 porl1+a2FWJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxF+oAAKCRDT67WWa7mR
 luanEAC5UnsVjutT3sHQkZhE3D0nMUX7YMZeivcZoZmaWtG8gnKGJ3zLNu5m7Pt1E9qft8Opx4n
 caQZcuVu5c/CkcsvdvEXM/nwnx9Zlu1yGZzjWIh2KtUW2CKziJjMOma/jxofVz8g9LQDrYDpHGG
 Vb5refLhykEGgmSs7TQAlpB6jqaNkseGgN49zIMRutrArgM7nutJJ5L5L4N8a7MteH6TwzDCzDz
 DkIFGW8+x+tDxTPCVvN3Wz+/XEHBBFB3t6ZYSffhBIqOpnYulFRmoc46UaLuPwYPeG8eRTn7LqW
 jsJR7kphYo81NsUy1dZGbpH2nDsxBqRevlyMs1CTVxnK+IZo9+2uJj9Eyqxl5cCqlArcHh52CtU
 9+mlnIqZnA1xyDdTGdBVJW/i+WAGuuG5Mkij1YYbvC+ZX+uDydca2cyv/eBXEujZ7HyL9goCl9A
 B3ZHtYe0v/rFH+hd2YeqU5pdD77odWBc/sojbde/HOAR3RAvaYy5yV1yx60JPsNKJmakNfBquzf
 jRrgzrkuwE1aZpVZxqNCaz7SUQCQ7/hkXqh5ebCfCwHv1nrDc+Gfrd6OHfcujsWxOQgTmsZCphf
 QtmL4vR4UaseGL9AJWw3JeI3U7KWiCp0wufmoXa/VS/77Zfoh1DtkOmesqwgQkQrmSQPyNyfrZy
 o9plNTouUgssyvA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063724_908949_506EE917 
X-CRM114-Status: UNSURE (   6.40  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Ethernet-related power domains of the MT8196 SoC.
Those control the Ethernet MAC and both HSGMII PHY IPs.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
      pmdomain: mediatek: Add support for MT8196 Ethernet domains

 drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++++++++
 include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
 2 files changed, 61 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-net-pmdomain-acd08dabce15

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>


