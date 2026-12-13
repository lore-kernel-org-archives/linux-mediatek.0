Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F221606C21F
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GOkh3/dz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACdL3fqP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=; b=GOkh3/dzo2lBZQLrJspWgWa4ur
	O0+RhWTj7oldIh4mS0jRQbRVBYYM5dt4Gshcj/QCZYqBxXRLh8jwk6KtpCwy18os8GHq9AqLiNkXl
	uiS1Z1OeFC2XNn03u11omND7Fn0uRs6n/mZ+u4eJbpkcfuTxOY0oCb5XYobGxhdo1zm2Z2U8RhzDd
	nxYz6J6GikMTUN56nK6JlrgoLtHmPMM3uB8+nHOw0ejug5nihyy3FlmZQ62K0Jn5MRkFkb5aMyHvX
	edzYHh0nn76C75T5qhV4cSeQDWJaikHx9U/bBK/mR1FvcKDUe9QxfTXpKP6emiqUTZ/iLLTQPkbAo
	OTgvfXfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2N-00000004BRG-3O1r;
	Sun, 13 Dec 2026 08:34:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1Z-00000004AKK-0GOM;
	Sun, 13 Dec 2026 08:33:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BF18612B8;
	Sun, 13 Dec 2026 08:33:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150820;
	b=pHoW8NdPrC+2enXIaPWB4m3bPNjR1A1Rss4iVlqi7wRrGybejb34p8e5weYPzxwxBjj/
	 6LAwoUNzwTjcjrpT8jcrSY978RkW72bAzGUadyoW0TW+1oHOiYw77zfv8DLrboTmCF1UT
	 hYWJzSZgUUkjKKFrX608+aOfs/MPvQIgnQyXg7P7Two7iFu1kG5WzbTM+49N06bbamTl8
	 ngRrq+suqfRnaXm/xGgVkJOrA3aZF4w+v8mBTQUJrbtWBtxrTVtRzoqxqJBU1QkC/9Tap
	 y02nn/mHIqLM6TIHUCYaHS14oV35EhtnNzRLAVJFRldxaGo2MbXTndISlFE0zEpKgfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150820;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=;
	b=1nUUn4+RSosjLvjZe6zZuOc4k7/BqjPV3zQ2LmcNVHmpB9ezeVeMY8eCdbUeQHfJ7GAA
	 FSb0H5p97TcKjUchKpPFkF82xTgvspxEuovN0ECCOyvqvjfdLqttC1domt8HA9igvnppM
	 yA5tBfdhRqVwCTKteY0IFnFt0qU/aS8TyADE7ReMMQg+uoH30Cme+WQ6p563HHGpN1GQU
	 O+JzGSJy6sd0vBMNZQsNqAnfLKFtSebhFS/Bs/I2ff0lWT0XV0G3Ttv2L0cCIy8I/zFDh
	 r525zo7RYboIeuLK06V/NL+l8303Ps9FUhIyS7MSe/H+oF4n4FqF439JZBUymG+tTEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC1811F01563;
	Sun, 13 Dec 2026 08:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150820;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ACdL3fqPhAPqKFGSa6HGTW+98DlpGC3Ich1zH2w4EOm7vBwhFhHAQAgQpVkm5UdII
	 Bu/J3ZnZF7g794UtWYvkY3k2drHsLNfJwdy0iw5/gV8xmFbU/8exxBuAsrkMmMXIAD
	 Gvt+V/vqxbcehS/231+B+TQoA690TOVA3vGmDdg/CY8lSsG2fidqvstjFsTgXCcnrd
	 9TTvKDVwhavMh53r++sSejWlcMuWpjmyJbvy2giCZDo3DQitR84Q3GiRu3844OtOxS
	 wH+pU+uEO0b9QGXLIbQvqOzj4vb11WaY0L+2sLXPE9jum2jDHjv4yoIfw1jNBuqd1r
	 QDmCBByMtVOgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 364F0532BF;
	Sun, 13 Dec 2026 08:33:39 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] clk: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:03:37 +0530
Message-Id: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqAIBAAvyJ7Tkijgr4SHVLX2goLrQjCv2d1n
 GGYGwJ6wgANu8HjSYFWl0BkDPTYuwE5mcQgc1kJKQrevznXy8yNULUpk66shdRvHi1d36vtfg6
 HmlDv7wBifAC3mkElbQAAAA==
X-Change-ID: 20261213-aries-clk-d1b7d52616ff
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, 
 Chun-Jie Chen <chun-jie.chen@mediatek.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150817; l=2311;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=PbS2vVxyjkJhn1qB/iqDHqYj9L2quUmAJNi5t3RxK0g=;
 b=BgrUiYFYo7fCjBdP4IO+m69JXRmB7FklmHNuKs1UHdYKYTwxXy6XI0NhFu7ARTypvJvXLsMGl
 1zGpOWLYJX8AHM9yNK2RPudMpul0jeWhLRieFN1z7Q5q4GptL10WOZZ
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

Add the clock controllers of the MediaTek MT6983 (Dimensity 9000): the
PLLs, topckgen, VLP and infra/peri gates, then the I2C, UFS and audio
controllers, and the display, camera and video codec subsystems.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      dt-bindings: clock: mediatek: Add MT6983 clock controllers
      clk: mediatek: Add MT6983 basic clock support
      clk: mediatek: Add MT6983 I2C, UFS and audio clock controllers
      clk: mediatek: Add MT6983 multimedia clock controllers

 .../bindings/arm/mediatek/mediatek,audsys.yaml     |    1 +
 .../bindings/clock/mediatek,mt6983-camsys.yaml     |   33 +
 .../bindings/clock/mediatek,mt6983-vdecsys.yaml    |   37 +
 .../bindings/clock/mediatek,mt6983-vencsys.yaml    |   46 +
 .../bindings/clock/mediatek,mt8186-clock.yaml      |    7 +
 .../bindings/clock/mediatek,mt8186-sys-clock.yaml  |    5 +
 drivers/clk/mediatek/Kconfig                       |   82 ++
 drivers/clk/mediatek/Makefile                      |   10 +
 drivers/clk/mediatek/clk-mt6983-apmixedsys.c       |  130 ++
 drivers/clk/mediatek/clk-mt6983-aud.c              |  131 ++
 drivers/clk/mediatek/clk-mt6983-cam.c              |   60 +
 drivers/clk/mediatek/clk-mt6983-disp.c             |  173 +++
 drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c     |   84 ++
 drivers/clk/mediatek/clk-mt6983-infra_ao.c         |  162 +++
 drivers/clk/mediatek/clk-mt6983-peri_ao.c          |  170 +++
 drivers/clk/mediatek/clk-mt6983-topckgen.c         | 1416 ++++++++++++++++++++
 drivers/clk/mediatek/clk-mt6983-ufs.c              |   73 +
 drivers/clk/mediatek/clk-mt6983-vdec.c             |  152 +++
 drivers/clk/mediatek/clk-mt6983-venc.c             |   73 +
 drivers/clk/mediatek/clk-mt6983-vlpckgen.c         |  247 ++++
 include/dt-bindings/clock/mediatek,mt6983-clk.h    |  501 +++++++
 include/dt-bindings/reset/mediatek,mt6983-resets.h |   20 +
 22 files changed, 3613 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-clk-d1b7d52616ff

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



