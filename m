Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03724606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JtM4Rj4S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpsHnOwr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/Sn6aGc7+vCzO0FLcpYKwQ6bZHKCyM06/AiA+BI65hQ=; b=JtM4Rj4SvCH6ENMpZRG6W1LYp0
	O+JtW1wr7Q2AZyJmn2ohS0yjRJHQaKojTeAsNYqszNh9ZCXZTnHC+ibbagYhzpZnNHyT1t5TkTxY5
	UHlHrAN6+Hq+7r79e0T+slY2BVNy6eZ9J2E05iCsRMuXwD7B/rwndoVNlSliDYmtLoyxpCMSxRm3B
	QGUwmSBFY4TJTVo0Kp1CdzOG02TSr7wS3kayg54WyGzPgaeEPphvmJt4Unj2paUiq9tgVpVEZEK7F
	HK2pv1ME2RmFWhyfl5FdeQCZrWGFxdvwSh+fHqjcbCPAALTJFm+czOBcjq+R7xc/rqyZBXm9nt46K
	KjSMVdKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf78-00000004IwT-038J;
	Sun, 13 Dec 2026 08:39:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2q-00000004CJI-17yp;
	Sun, 13 Dec 2026 08:35:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 045CC450DB;
	Sun, 13 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150899;
	b=xNFoKWrsIwl09KBzFlkV3W3tszmhYDI/p+AohvHD7WJYSx+QrxQtZwjHNCYMJt9F7nHB
	 /AnTY6fr/JN6nDAS2VkfqKi1A+5J9jtKAGdcl3wqwLw4D/I/OkHnTnK6gBFrBYL2RpGbi
	 mn5IF68PWuNll7jlSyDRPRs0yQe4ltR1Fm2x4jj/1ypXN3djEKhKXWtcLsOMOWIbAETgj
	 miR7GmQTxiKQtU8zdBM5zuEmZd89HmLrORdN18unsfKb2oRv+uquv5UwmtIDwC+DxTzzL
	 6XuJzIchqjHZNtLpcSjVzHlfpqf1DEmjdCuNkosh6JlgDU+dVYJpqjFwn9DuXsgxPlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150899;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/Sn6aGc7+vCzO0FLcpYKwQ6bZHKCyM06/AiA+BI65hQ=;
	b=nk5AWjjo0qhLcpnR3dTaKP3c1o2tzneZ2wyazBuP495qw6woYLYXIyD/G+x6Kn/JfmwM
	 HaM35MwhMqNnyxKTdlH7L4skei2SDU4d0Nxc7vrKIrmRZLd4V9FPfu6ySkiJaeJzZOWRh
	 ih9po4Y4CuTNgbbUNVOG/hBZt4ZH10fo6NHD6Mw/5xTMWDLSbrW62XLaLddJqZ+0KFeK9
	 ORDQIntMcksasXrkvjvjbGjWHS6xXxocpwu9t3Go4ojej2x+gg5/+5edNavYRc5BNukON
	 U02nr5HPjlLKHWDVxvv5aPcrStVSSpKv/pr9Hsior37iHpOBjmELU1Lio4L8kA4ghsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5606F1F01806;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150899;
	bh=/Sn6aGc7+vCzO0FLcpYKwQ6bZHKCyM06/AiA+BI65hQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cpsHnOwrJuNtGSlQjQOpkUdD773Srg6y4KgjzRu3d3Whuqggifix5eXE07RCZSd2A
	 xGY/FohsZOqzbuyd8SSSdEFuUvZTnoQ8ai595T3+CrW3NsAWM5NC02AJaMME6QQEDP
	 +6FYzFsyX5QVmyrSnn/bRWMjNS/t1997kx8Zirgrnv62JkRcuuw5TBa3eJVF06PD0f
	 W3SS1J8ZFDWm6LhpjvOW6l90EHeXz8jmn/a8QL28oJysb8SbRfj6abdka6Y1vB7iDh
	 WWRpWfswrmDtlqgDI5RwZ++fQsd/cOUyTMmThtBXqaS07ZQn4RlDgrJECZvFVnC1Yn
	 awj8I81gbwUzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D95B753317;
	Sun, 13 Dec 2026 08:34:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] Add the MediaTek MT6983 SCP and its sensor hub
Date: Sun, 13 Dec 2026 14:04:52 +0530
Message-Id: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXREdK4ilhUO2UskA4iEXdXL
 F/y8y8QikwCTXZBpIOFlzlB5xm40c4DKfbJgAXWGnWp7JsrcasKPQaD3lZkakj9Ginw+b3a7rf
 s/URuewdw3w/CIGhpbQAAAA==
X-Change-ID: 20261213-aries-scp-fb2f82da5e86
To: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <Jjian.Zhou@mediatek.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=1944;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=wDtfvQqulKvLcnJ47KHaobdnmrF6wdWo0Xs2jIEYqb8=;
 b=vqTK2gLSnU/t8ux1w66yhsbM7obZizxAdpO86dBOdK3Sr0bkAUTJhwCDb6Pd+wr/UpNMFjHet
 ZQYJIZHlRWAAMQSNWNVfFhFfzBvgvDll0RzT4cpMtv6tC935oFq3c5y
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

The sensors of MediaTek phone SoCs are read by the firmware of the System
Companion Processor. Add the MT6983 SCP (tinysys firmware), the MCUPM
timer synchronization its CPU idle needs, and an IIO driver for the
sensor hub.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: mailbox: mediatek,mt8196-vcp-mbox: Add MT6983
      dt-bindings: soc: mediatek: Add the MT6983 tinysys SCP
      soc: mediatek: Add the MT6983 tinysys SCP driver
      dt-bindings: soc: mediatek: Add the MT6983 MCUPM timesync
      soc: mediatek: Add the MT6983 MCUPM timesync
      iio: common: Add the MediaTek SCP sensor hub

 .../bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml |   11 +-
 .../mediatek/mediatek,mt6983-mcupm-timesync.yaml   |   36 +
 .../soc/mediatek/mediatek,tinysys-scp.yaml         |   87 ++
 MAINTAINERS                                        |   16 +
 drivers/iio/common/Kconfig                         |    1 +
 drivers/iio/common/Makefile                        |    1 +
 drivers/iio/common/mtk_scp_sensorhub/Kconfig       |   15 +
 drivers/iio/common/mtk_scp_sensorhub/Makefile      |    1 +
 .../common/mtk_scp_sensorhub/mtk_scp_sensorhub.c   | 1048 ++++++++++++++++++++
 drivers/soc/mediatek/Kconfig                       |   20 +
 drivers/soc/mediatek/Makefile                      |    2 +
 drivers/soc/mediatek/mtk-mcupm-timesync.c          |  132 +++
 drivers/soc/mediatek/mtk-tinysys-scp.c             |  502 ++++++++++
 include/linux/soc/mediatek/mtk-tinysys-scp.h       |   49 +
 14 files changed, 1918 insertions(+), 3 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-scp-fb2f82da5e86

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



