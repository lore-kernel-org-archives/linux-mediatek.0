Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA0606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 01:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=veC9TaPs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaUCWmy/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WQnHFCms9WMbQmNh8EtdHcSm2s8I37rPkufbi0EEYDA=; b=veC9TaPsQR9KkBaaWyZqzNUbFZ
	KbCOa9ByH+JqHsCD4oMXObQ2gWYkaO+AuZKzmzG9VpSIi71XOC716q4apfvi2Z4NOOQz9NitAagK4
	VckngkvyCCldcyTruThNMhaJMhXGSiTM1DFVgkjl/3rl0w28M19c2FTVBEQ+DL8x5/bcPr2tEvgm3
	dxsk8fWZ6ZPb6QPUlPFfONeEK4j6UEN2xr5bYV2UvDp9fiqnqp5PSBKxvKL06ElM10ppDU4OyJ8tL
	ezx41pmM2WvG3BJWbBIdZ4+ib5mWldKt5QKAA4jFnD5sszSET+DFjDMHfw9LCU9mgF4riw5RIb0jG
	ROXr+tjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeuB-00000001slu-1ldq;
	Sat, 05 Dec 2026 01:49:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeu2-00000001sjf-0Fpl;
	Sat, 05 Dec 2026 01:49:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EAE5860D33;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796435368;
	b=KgefXYmdQr/0ijHhwD3cmo1n3GvpGucjM6swS1bSDIFXbqpzC8QQo6OOd+0cq/kZbvtD
	 7asT8tMNdMKbL/iPyG0qzr6h7SC3Lp1HA7y7Tu7PBOzvohKukALEUT6d09TpJXqaXU4OG
	 yAyGjIZkPgN6fIqc0Jvn+FvEi+zoVjvFDl1u60rflqL0OCPpp3IJyTvUELIDLNrYun00c
	 GwJr8bag8kxjw4oms9+RLaawMQkzEVHGTqq/8btdAGgJG+MNqxkCpk4iHepi1iQMvUQQ5
	 +ltPa0OA0OVlXiIIvZwFAaVidTqTiDwElsLJj9iHc3bP7I/PiPFC8mpVFw6iEWsdh4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796435368;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WQnHFCms9WMbQmNh8EtdHcSm2s8I37rPkufbi0EEYDA=;
	b=J7uFGtNQghPDAbW/Fb2QS4PH0lTo72p6styfViSO/sBMhvl7/lLviQOqXZX0wHndd0TY
	 fhcB7Dwtz6fiJkyLxW30I6fqKwTXH1OOPuNKB1c+5cvWjq/VeIPN4ZmjNld25RSUU41Hh
	 dkTpbTKIU0oTTE1NUalCmIShMSoCaey9SoyysJe7MKH5NzWy5pJuNYRozimRp8uPuvaej
	 CsMAsUYeKGoGNQrcyISN7+2xq5Ksqelnto5F0xOo1/C9KY8dXvxidJAXBJO3CfrCmf9G1
	 3irU4J6k2qE4CLjNTF6g0K2hCQ5iyp7/y9aHrNIqoKHpENEhBy9Avz1ZElsBeYDB9fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E6D01F00936;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435368;
	bh=WQnHFCms9WMbQmNh8EtdHcSm2s8I37rPkufbi0EEYDA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=oaUCWmy/AbH43EVYCQaKsBwoZTb187kzyy0Y/Dmy6hwCaJuMcKT72NsIhZppekspn
	 gd9Dmw0ukJsBZycTBeo3ANqIS8rR4jh8pYvqqzXyIFANI7hOo0RcUTLW6VRuVtChQd
	 anj7faY1KbjYluoidw9Anah46O6ls7qznRM72ugFXFZjIIqjUEivDQtF7PeoKw4Eus
	 GsmRiweHt1KnAGFITtwY1aXBeXJYWhjNA0qxO/XQqx7Omg5f+BZ6b6m5wXOU7CYEcJ
	 QlWr7Wt3lhm15nAZCYSncrBwXHpoEAft03eetyfMTHTEtsTC7gJH6qpZv+fq7D8pBd
	 Zwb8XcGwQgGqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78CAA50125;
	Sat,  5 Dec 2026 01:49:27 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] soc: mediatek: pwrap: Add MT6789 support
Date: Sat, 05 Dec 2026 01:49:26 +0000
Message-Id: <20261205014926.58916-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796435366; l=1303;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=1iBlxwHJj0kJZtnFxcidVsH2bVbaRrFakv9Zgpfm4Vs=;
 b=36/BD1RCx+jFsG4db+xbgK4PXiibo/jtoFNRs/Zcj3yx8rN8BaIejXXzexCEaiMQ57Z4k3mXX
 ciyQmpSutXoCihNWgguxjzsZw6NmbrVGa+92j2l9sNuJ/mShfHvWpRp
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series continues the MediaTek MT6789 (Helio G99/G99+/G100/G200,
MT8781) PMIC wrapper support originally posted by Arseniy Velikanov
(on CC). Original authorship and Signed-off-by are preserved on patches
1 and 3.

Changes since v5:
- Patch 3/3: reworded the commit message to drop the non-upstream MT6833
  reference and describe the MT8195 register layout as similar rather
  than identical (per Roman Vivchar).

Previous versions:
- v1: https://lore.kernel.org/linux-mediatek/20250715225746.1321-1-me@adomerle.pw/
- v3: https://lore.kernel.org/r/20261126031001.27288-1-iasnezhkov@gmail.com
- v4: https://lore.kernel.org/r/20261127030009.10572-1-iasnezhkov@gmail.com
- v5: https://lore.kernel.org/r/20261128043629.67417-1-iasnezhkov@gmail.com

The v3-v6 rebases and arbiter fix were prepared with an AI coding
assistant.

Arseniy Velikanov (2):
  dt-bindings: soc: mediatek: pwrap: Add compatible for MT6789
  soc: mediatek: mtk-pmic-pwrap: Add MT6789 support

Ilia Snezhkov (1):
  soc: mediatek: mtk-pmic-pwrap: Skip WDT source and init on arbiter
    SoCs

 .../bindings/soc/mediatek/mediatek,pwrap.yaml |  1 +
 drivers/soc/mediatek/mtk-pmic-wrap.c          | 50 +++++++++++++++----
 2 files changed, 42 insertions(+), 9 deletions(-)

-- 
2.54.0 (Apple Git-157)



