Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AB1606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 14:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hdej5L/L;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GXGUisy5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNqFicTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=; b=hdej5L/LR84Rv7+KY6NWI9vuY3
	ZG6HDh8LZvdsGSCKY+I13savOb8bQh1TNCP2n5VbjACZdNSEsX0+fq7e0yqfZcIj0AjW0/qRr8r0L
	iOgkC6AoIXtHG7Ia4+X4nfYiOKU6VpVIDxBcmy52+ubIwsMcjJ7os1QLedT8rOw1lBFAGD1kUVLWB
	kbCKVz7MV6Ai/Xuq2bt6oaC9geAd8k6wDtYCmXHxa4wHIORjhweGc1mULI+NmEmRahn0oyp2eQ+aq
	f/21AeLGKGzz/jDboxjqcfOCYYUYbM5NROd721cUFRKQeJEz9qlgvbtPzCb9tCkL3Hm7PA2yzrEm9
	3BLuPdqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGQ-0000000FJOX-2QAz;
	Thu, 24 Dec 2026 14:57:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGO-0000000FJNp-23M0
	for linux-mediatek@bombadil.infradead.org;
	Thu, 24 Dec 2026 14:57:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=; b=GXGUisy5Kcc2jEbwgIaLsczU0H
	xhqSsyOROoOyKrqk1TaS812r5Nb92cFt2/OoRSow/TvPPIaxNMxZxKPjBDbqa1avsp10WautiOCk5
	vxQTI0APJKBaxI8BvWHyJRFpGxQLS3tLZsgpQOeG07ZfbM3jAl55Iwjnfj43EHJB4PK9DiGmQi+ai
	y1Pb4KlO8J5d95E1kFQcnbRko7KXU/IcAk5qQZZhixS022vzdZc2yBkpQ/74m2rPzYzy5KLzfCffJ
	XrziTcTE8mAyuAyKD03dWkZDKzBSbHV+GGD4t1SNpXD0zNj63H6jdKMyxhMOmPfalhpwmJ/kckqbf
	P70Yt17Q==;
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGK-0000000D1xm-17cS
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 14:57:50 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1323800a12.0
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124264; x=1798729064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=qNqFicTrDU+63toi7EFJvEWBb5NvxxWIz8Xp/QyJQdFc8fH7gs6k2Hn/xSpmdAv+xo
         IeorBCU7W/fiw8DNRp0GDEm0Rbr+XFrBOFS9BWLt52yLO03UIrAD7DTfX/7AGsv0LJu0
         Fn+gXUvRX/biTl6vQke3pafJZRbHVuba32boTbKEtHM6LrfkmTK+uyhl9NmEoWvaZATy
         w5YVJgFdtIcUovblxWsDIJ1m2veP2vGZ645P6GCDeygIkcBlWt89vihF8qKVaRm45vM7
         iqJly1W8n2ClAPxxi4X8rVi5FDndr6Kpwr6zRuMenAMYkr/B+fsXuYQGsI9kNfRRj2Ub
         PxHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124264; x=1798729064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=Vq+3/tjFLXVH8GuEcy2S4/lwUddrZaAnsQxSTrUAFkcveozT4IcHtd/qShQsXPl+eL
         k4q3jmxwbp0bN3fzebh1T51bLlLskk/QcVZYdXOJbWlRLPe1rAV47jebGV/zmKvGXRAD
         7x9sWq6+/WLlTVyjsXxyaEq8cIImFZyMu0w8DtN3Bt2Hjntf4tce2jREqPKjh5Hu838T
         EbQCr4gsvzXI11tEF4ig8xrDvRJeC1luN9Ps/8fKgi0GIRkQpYWgJtN/6hxpwDJ6yQHd
         oSuF9eGt/Yksikren5fRQ8jE1JAyoluFkoCoL0AWe3Rzh2b0HJRSTIe2R4QOkFRpEhNF
         Rhew==
X-Forwarded-Encrypted: i=1; AL+hErGD2e1IPYGPySAmJmI2mZaNoAs89zCrpdU3nAqnA195CnqaF5RppII16Ha/mA6Kr7YTYRKJs4xemOkv1njnSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHTJ1XL+i9AqlnsTR8r9uEqKp95u1yi/W1S0XMnBZMKkHfs52kl
	xlk589agpkEqvH6PmVwm3hxyJ8APCGpLH7cUvo55k5EMh7IpuGJaNlbN
X-Gm-Gg: AZFdTZfuZc2AU9mPsQTp3K6e4JC1GYPatdQHlkZqnGLHqQF03wwcqXA7AWklR/qD3I/
	tVgACQkjeSmr8Ivc8iU9PYXMX1Qzw8/UtBMY8KbvslciJDkCT3aWw2QS1GtQ5BKexoE6nmTVHid
	A4/4ex5WlRGOCMsxjMZtoeyU1f0eghH2F24hAQdecf7DfjolY/o54LNa6H2JbBhqI/2tsZpaqhu
	JJLWBb8I5ABGgJb2Y7DUGjFDMcMlujbr53zLieWwWaSazjF9fIzeQb4zJ/+zo69DAYHcRIkRilf
	aaN7st7SGzD4QagblgqpUBQKBKAKXnmL8aA0QWj+cxBX+x1eJzWti2dEMBI6Uitt+YOlXuhwnQq
	SOHwoulPVvRm/gWDo1dlC6OhJgmQewNcS/x+vwaKhdFhXA2jcIjbdHjMcJr/NDfF9tvIDe35C/l
	hujHjX+mtYqzrBaDixpXx99iVXG/Dbpdx+LVzGa5znZZktsUSsQwuPADQkcKI9aMDpCCuveTKTb
	WGsmAEklRCUP3eTqa+Rk7zto/ZqKEds7GwHphRX+cCq1d6UMpXmw/PemuYAcsuDc45eHPSXFzVz
	RZ3gjK8YeCSxCxtY13FxuTMUxEPrvxZeq/c8ZrQI4E8ksVkBrx+a4AKJJcz/bPo3Assen/s60CS
	daabOM0P+9rm8BL1xGl1gX9hX8Q+90isaMlO1J0doGDH2E7OQ6xs=
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr6884291a91.19.1798124264271;
        Thu, 24 Dec 2026 06:57:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23778185a91.1.2026.12.24.06.57.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Thu, 24 Dec 2026 20:27:13 +0530
Message-ID: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_145748_748829_5B2E925B 
X-CRM114-Status: GOOD (  13.65  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for Google Tarkin, an ASUS Chromebook (CM1405,
CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

Tested on an ASUS Chromebook CM1405

It depends on the Genio 520/720-EVK series v4 [1], which adds
mt8189.dtsi, and on the MT8189 pinmux header [2].

Changes in v3:
- Dropped the hw prober patch, it is applied (Tzung-Bi)
- Use IRQ_TYPE_EDGE_FALLING for the GSC TPM interrupt (Sashiko)
- Use bias-disable for the eMMC reset pin, the pull was already off
  (Sashiko)
- Dropped the vaux18 and vsram_proc2 always-on overrides, mt6359.dtsi
  already has them, and the vrfck one, it does nothing on the MT6359P
  (Sashiko)
- Fixed the comment on the always-on supplies
- Link to v2: https://lore.kernel.org/r/20261211133756.18950-1-sinha.aryan03@gmail.com

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

[1] https://lore.kernel.org/r/20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com
[2] https://lore.kernel.org/r/20251205064357.13591-1-ot_cathy.xu@mediatek.com

Aryan Sinha (2):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 438 ++++++++++++++++++
 4 files changed, 505 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
prerequisite-patch-id: 056bc0dad2858fc30824fcaf2bc55c71ecf4a22b
prerequisite-patch-id: cbb095d95655a5f03ec66e163313544cb6f684ef
prerequisite-patch-id: 2f24de41c48d02650f513b1f32d8a6538b70993c
prerequisite-patch-id: 3496dfffde507d9e03bf5fb33722e6151db089f9
-- 
2.46.0


