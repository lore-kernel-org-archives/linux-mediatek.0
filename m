Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36594606B54A
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1KZm2mbY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBNYz32z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=; b=1KZm2mbYkOxBqfezuX73wO2Sx1
	5hV0KsfYbfp4QxIr1ziy280CT7TgAaXq8EQ0RRwSFD4cDXbvfY0x4m09gAmSc1/gPKSBspb5eYj+Y
	5eJhPDbSdzxcWnKZlEwTWSIWMslaDVv8yTq64+js20Wpfbdt8hCBW/5wAq+Q7LNifeQcq26u9pXxl
	Rx/YIXNZV2mAuDda7wXplzfYc+FaSlsDyOqh8KcwqYav4vt9L6UR+LH5ij4gpIzrC8ijNUP3IBx/t
	AR0RR9ILJqFuSopnuYWQFrbKMWdUFXRi2wVQVJHuOZFI2f2FlUlM1ul6f+VaENRdZuZyqjIUF/Cwp
	zSLx/cwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2U-00000004Bdo-32x5;
	Sun, 13 Dec 2026 08:34:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1e-00000004ATw-0sPv;
	Sun, 13 Dec 2026 08:33:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BE9561289;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150825;
	b=O+9Fe/knEJq3GVSEvj7LRzFPjvX3FfaN4odxCXq8NjFkmXRX4CvczX4aNoaONZFmzQv4
	 OXiXARjC2gLNQGHGFt7gpI25BSnDEhPr6l+KyHZr3B41nGQHn5xHuSZMokm8+kQQ4xn8W
	 +eKBWjoKG+RHt93kKNZCPngoHbiBZhqMbTqHE7tVED/6j/KvE/tCRq+am/7HDjwpY7ng5
	 qvvB5zxrDDo8Vm3VfSZxwR7hX9WhttNUHJ2CCGT5e9sEt+kFBU117VkUOQmGY3nCQEcEY
	 xwHKBNuqKVR8scskk6LR4Da08lG4ABK+x4xORcIL48ElliQDamxuPFaM0rAlRRDW6fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150825;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=;
	b=hK4XgtY71Kz/HW3a1gjShEAKNk7mm2Q8PHqSRDA8jCTOB0LPTX9Ie+Bo6CPfKtq0r5Ct
	 NrZMMdpOiim5O+cApU7RIXCQXuI7qVOFqx+1IsYlzK2OTfRotv5D6AJ51Plq9wUt+u7Zt
	 0xweBDmJt7eXxz1ND6GKMER0Cuq60LSOlBOd+nVQx+hlb2eFA0AyCVHHV0hiTYISl9H9E
	 DlLredIByp5Do63TETKLnUKoEFZHY+X+mfAB0OinztJlxhUWtB4YFd3D+MaDKEQqahZ9Y
	 lvVQ3U4e0DB2drxL34FyaQgZw/xknirACLZiGNsFL0hJLwdtOr7ZG79x0JjoM/DwNQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF08F1F01572;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150825;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hBNYz32zOb7ZrqyPLT5FJJMvueNRAnclQetFX7lyMD9Ga5bLy5si93x2SdJ4uFKjR
	 Q5CyNfk8JhV753p4yXak03qaPqG6Ck/OEccH248CAzGPkTaEekddZ0Ue7oLtO710Yk
	 1+gwcPS1dHMemnOftb6F2inp3SaTUcadGqDbiwW/IFG+2GR3ZVkgn06fBkciKcCSu/
	 plQ27z7S/+PzByfs93ioNbd6Cx/RTQiQXVktFd5pUDwjk//8nDzgMSZaupSdy5VEyx
	 e5s04unyHLwGd/wisAzoOHCI3Jq43pBDaY+f/ACHUOQSr7UGXRdiOIeVOzqXK2HPjG
	 N+xbk5ZCNCMfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CDEA532BF;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] pmdomain: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:03:42 +0530
Message-Id: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWui07i+iliUDkaipEUk4t0Vy
 y8557/Ak2PyUEUXODrY82IDZBxBN2o7kGATDJhgJlEqod+5WGezzJqtyFUqMStKNKggnFZHPZ9
 fsG5++72dqNveCtz3A0ndWRdyAAAA
X-Change-ID: 20261213-aries-pmdomain-735126892d23
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=2418;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=FLIY/rKDjETsIbMJszSH29HEe8muXRLJHo+Sb4h5P58=;
 b=7k+MdbdcvlsyIZsyNaXj8GJA3RgBjCwhkZ2jEJXxjGszV1zioUGxG24+qhjHBjLWlN1FujquE
 pfCPFtiz/F7AULrmxqMD4x2Nik4clzIxR+1nIoE3DB9UQy0IdO4AUTm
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

Add the power domains of the MediaTek MT6983 (Dimensity 9000), as found
on the OnePlus Pad: modem, connectivity, the multimedia infrastructure,
the two display domains, the audio DSP infrastructure and audio, the VCP
multimedia processor, camera, and the video decoder and encoder domains.

The common driver needs three things for it: an extra SRAM bank enable
bit on some domains, bus protection blocks that are optional per domain
(the VLPCFG ones are only used by a few domains), and room for the ten
bus protection steps of the multimedia infrastructure domain.

Patch 3 is a fix: when a bus protection step fails during power off, the
steps already enabled were left on, isolating part of the bus of a
domain that stays on. This happened with the VDE1 video decoder domain.

The multimedia infrastructure and display domains are kept on for now:
the SMI, IOMMU and display routing state isn't restored after a power
cycle yet. With the display domain turned off in s2idle, the CRTC timed
out waiting for a vblank on resume.

Tested on the OnePlus Pad: s2idle, the video decoder and encoder,
cameras, and the audio domains turning off when idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: power: mediatek: Add MT6983 power controller
      pmdomain: mediatek: Support extra SRAM bank enable bits
      pmdomain: mediatek: Undo the bus protection of a failed power off
      pmdomain: mediatek: Allow optional bus protection blocks
      pmdomain: mediatek: Allow ten bus protection steps per domain
      pmdomain: mediatek: Add MT6983 power domains

 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |   1 +
 .../bindings/power/mediatek,power-controller.yaml  |  22 ++
 drivers/pmdomain/mediatek/mt6983-pm-domains.h      | 346 +++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  85 ++++-
 drivers/pmdomain/mediatek/mtk-pm-domains.h         |   7 +-
 include/dt-bindings/power/mediatek,mt6983-power.h  |  22 ++
 6 files changed, 466 insertions(+), 17 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-pmdomain-735126892d23

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



