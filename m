Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E426606A698
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wzzIUYU2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2k/2+2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=; b=wzzIUYU23cGwxuupudadE6G1oN
	pi9qMwaC+DZDM2DzFLYE+NvPIhxO9DX1/ld3/GWX0yXEaTbl9FxaAf5ujIFOxKLFd3xIkriiqqq/d
	th9+987g6DsX9FX0qinyv9gepwrckX67ML6K9CSIIeunbPMy5sauZHAb+kiq15WWEhMi/t7nLcZPe
	SpFoDnwoKwb1gLPm181zWRITWxf+H8a2o0cNUOLYyzXjZLshBv0hmCJvZgT7dfLnhXfvBW3vgUTMs
	6DsR/RmEFs0SnL8Vm6H+ZvZW07mH81ttTujOffUrV8kk/3Q3aLG9w9KkMg1OIM7xAsh2BDeBanGr8
	OH6leprQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTH3-000000099PC-2vkf;
	Tue, 01 Dec 2026 19:12:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTGz-000000099LO-1G0P;
	Tue, 01 Dec 2026 19:12:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BCBE61F2B;
	Tue,  1 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152336;
	b=CychxknAzo22nzdtV5vZlOgA72HtAxZeyFhQg3pARByf6ndkRQGrPgiOvME6WrBvy+CE
	 /sKu/Z9CvgXf0MShTnSf5CIxSxWcBBHFdfbFySutm9T6QNmwkm9tgkN5d7cZlKR0RBHN9
	 PduykTlX6bfL8o+FqPUgxSpkE6YxQCddwCCaivMsILxkiD27H4Yu8PORYwFngkfk7ZrtN
	 iz0WmLl5M4PaBuE1rO3V8NLWwYrCEPoxKdAetj0ttPfrRX3PRaWBXjNS3gUMvF3Bx75HL
	 ge+sz/eyr9/XJJyQqIRS67eSCtBR96IMqBN7GhiuaKqBY3qx+ZKoxMaYa/dhRt/SQRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152336;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=;
	b=KENWIP6cVeu02yzs/Nf6YCXARn5AnssCzCEp8AnVrIa0hbgIS37jgEcK3LlPobUsS/oA
	 j/5zjcTnDOBBHd31o/1o9vi8Fa92nHqLEHMiVlAs0piDfyTyPxcuI51DpNcMqFoh3b7zO
	 DyPsqccYDi9BKscgqyjL0md6M4eA/4tc32O4fM6msNgh/OsKRVw8zfG5BsRqiI4K96QRJ
	 kaQQRaJmYFSTNQ0z3tX+rntMTboU6gj1G3ld9FFZ+VDj+HGltMAX0QVm2aDlsZyv25ho+
	 zalXNxXU5jkfWL30zV9OiGttbB1/6yrDdCDRn468nSkIBJGMLjA3haLV9lJcfeGyghw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 900851F00893;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152336;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X2k/2+2uO9p+KgGkz1V7XI6ReTugsuf8MDzNDM5OJyEzJsxgWvuqCo/u1tofDy/Sb
	 bG+ttgwF8lxtQzs3xpu7duPh7hooG2/mXpZLOTQzkUWQYT/BftK1lTv3tii+ELPRzj
	 9xQlh1Z8jkmRyXKGT4eTVQk5F8fjmPE4QDPyBoSG+T3MkGpQauhttosRRORyStinMn
	 FEVI1OBQ0UcYTlXKqol+etp6xx+wCwlGY8Q5PmMYUea87RZ37RnbNloB0a7NgwLEMp
	 az7T6BGnRQ4hN5/ptc4G/HehloKZAd/mw5d7jqZTFds5LcDy8m6CcZcrGo3Itn6e50
	 ezSmbB11J22zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF96F4EF59;
	Tue,  1 Dec 2026 19:12:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/4] ASoC: Do not leak allocations across card rebind
Date: Tue, 01 Dec 2026 23:11:56 +0400
Message-Id: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAyF4atI1hNogwp6lWEWbY0aF1UaFUG8u
 9VZfg/ef4JyElZoixMS76Iyxwz7KSCMLg6M0mUDGaotGYtKCzqdA3qJHTZ59lRWXDsD+bMk7uV
 4e9/f37r5icP6ROC6bn5Txb5xAAAA
X-Change-ID: 20261201-s2p-asoc-bind-9026b245e6a0
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=1566;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=DJIWmEBB1uB3aeFdtk/b/EsNM7oYJ00wKqYwkKjxM7I=;
 b=FLO/YwE4m6CIgsmRs+YO0zvOOLEp7TdxdMbm8nJCnWhaR7VweHwdGKm3xUtvRqjYh0B/yjPYO
 AZLe5OzKCciDFN0O5ZA2mwfHQuOc0hwIM5wOowMtFkQB232I9qoClzq
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These drivers allocate memory or get a supply with devm in a
callback that runs on every card bind, so each bind adds to what
stays allocated until the device itself is unbound. Move the
allocation to the device probe, or release it in the matching remove.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (4):
      ASoC: adau7002: Allocate private data in platform probe
      ASoC: codecs: mt6358: Fix Avdd supply leak across card bind/unbind
      ASoC: codecs: twl6040: Allocate private data in the platform probe
      ASoC: ux500: Do not allocate the DMA data on every DAI probe

 sound/soc/codecs/adau7002.c     | 28 +++++++++++-----------------
 sound/soc/codecs/mt6358.c       | 19 +++++++++++++------
 sound/soc/codecs/twl6040.c      | 24 +++++++++++++-----------
 sound/soc/ux500/ux500_msp_dai.c |  9 ++-------
 sound/soc/ux500/ux500_msp_dai.h |  4 ++++
 5 files changed, 43 insertions(+), 41 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-asoc-bind-9026b245e6a0

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



