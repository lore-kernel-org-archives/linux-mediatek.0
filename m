Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD8E606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LBNXNMIT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbaHmw7G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=; b=LBNXNMITFHMBdVKr8yqDQm+jot
	bUeIG+d5OO3UalAddLjadBQlCiJURLOjQAbOoC4VXOwVhpKH/c/21ZZdrv3TlHU03WKHdxS3qU1lf
	zdZcOuRuXQFyKsW6sLIGgJapSlgEpNCgNzBsLBL+iGPPDZ5ByeUnIvMOhqmw0LOFXAB3z7TmsYpS3
	sec9VyCwaT+bIPXS90Q4zSmxxfZhO6voKTP16m0vPnz8EdC193LOJkODSAldzybPHqi1xCrC+wx2e
	YqzEgsqS+gvnTuh33iiZJ1HXqTnjfmSNBtxlnqZcPFJW457vxZm60gL+8b1mWsX32BijA6QGJTIXa
	Qia0r5Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf5K-00000004FzG-3mhA;
	Sun, 13 Dec 2026 08:37:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2E-00000004BGr-2TqQ;
	Sun, 13 Dec 2026 08:34:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0685D61432;
	Sun, 13 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150861;
	b=TPt8BRvBTv/ai+ZJBgE2aUOPCTVkNHX306mgCcsGEQb8D0ZpKH2QeBrc0NtnVjVeOaDF
	 pZUIcgrDvHfBZuhHxrOYesuvwoPGLc0QPziGdAla7mgUKABTZQr2nDvmHv284AcjNxIVc
	 s18GAafxF/fhpnRnNke22B7tI34vOXc7rcYQ6g4eicSAoDpMSVwpeE8TBp8X7RMKkXadz
	 rRmC+OuLH/AEEqL2SbHe/LRjafc109hTApop1XE36T5Wo1V9yWGevqxkeV6SotRscXyjH
	 p3Q5lwWJWGl3h8MjPu7q3NLhThD9J00/juZRF5yQKFVQTIqJtV5YpW5xl1k45NZZ/YA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150861;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=;
	b=HmIWqlCOGwC7JfLdiKVD7HHJ85hQsYsbDN+sTi8m8snZQtPcvJCPFFFxKbKT0souVb2E
	 Mdb8WEBj2ES0ood4LNUNQ3+QGEJw80y7rymScPw9mRAfRgAftgTBjXqHvJ5aBpmVpLHuj
	 TVOnrZ45/iuGzrfx6DY1ls+wLUhDeZ96ZMYeIVAak3/0Ja/tGKxgGW5mrbd5Oc34wOQKH
	 4550y/EYTI5Ylfvz4MzoYc7kPR7yXcIad6R+IkgU9qdFyDCfCpXZ+n7y5viU5f2c5ViPm
	 NJo3FI/1t9RUW5cdC+cxFfm+GQyFtCO0dj0yMzFKAY9H/sR2z0qgGwIfdp2bK7/DIKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 974391F01568;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150861;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dbaHmw7GxfcFmh2yqN6lZoHBGb/3P5ZVvcEYyHG7utiRpjdtHZGDozM5aPwngAgFu
	 6omFLvzaG9vzgWGY4G1nXLCio75hjCnPtqoKYZm9/J0lg0zbrwltMxSv3s159TRHNF
	 DS/Y0eM0qKFEABl9hf+kiagKNweFyJ3DqgV4fnr5an5w7NHxfMVM9AWWkdqhhCsACl
	 CkydZhhJtdw5Kre3jdwjuqbtAwNrQFloYDC7+MznFbHQFqxdiIuHefxnWPW1pCpTtl
	 K/M6rCM2OhQiV+MXwfCj+m3eRO88NKkcaV9IA3ieMpbPJKshkrRkgKZ5L7AmIo4pWG
	 zcamRXwHlZTDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24E9053317;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/3] Input: mtk-pmic-keys - Add MT6363
Date: Sun, 13 Dec 2026 14:04:18 +0530
Message-Id: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAQBCG4VvRHNsy6y9uRQ5Yg6HQDiK5d4vDp
 77vvUDIMgnk3gWWdhaeJwf0PTB9NXWkuHEGHegENYaqeudqpFMURnFmqA5SbCNwh8VSy8cXK8r
 fstUDmfUtwH0/TlIv124AAAA=
X-Change-ID: 20261213-aries-keys-1459ceb071f4
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chen Zhong <chen.zhong@mediatek.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=1215;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dA64/HK4rFzBgiPhEOkiEIVpa/BSsu/WL8E8eZEgWbQ=;
 b=1hDE/EtGnWfxNvzr7ZYKOnYsR3Jtn5CmQytMPlxuyYLnHgMS89JZk5yMfS6bNs7nkN4ro4Atw
 ZOeWMS1S6ULDVKOAKR2cF1zRc06nPzA6iPOByLzHMAoDNiJW90ZY/hP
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

Add the keys of the MT6363 SPMI PMIC (power and volume up on the OnePlus
Pad), after telling press from release by their interrupt, which the
slow SPMI status read can't do reliably.

The MT6363 keys are a child of the MediaTek SPMI PMIC MFD, which isn't
merged yet (AngeloGioacchino Del Regno's series, v12). These patches
build and apply on their own.

Tested on the OnePlus Pad, including power key wakeup from s2idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (3):
      dt-bindings: input: mediatek,pmic-keys: Add MT6363
      Input: mtk-pmic-keys - Tell press from release by the interrupt
      Input: mtk-pmic-keys - Add MT6363

 .../bindings/input/mediatek,pmic-keys.yaml         | 28 +++++++++++++
 drivers/input/keyboard/mtk-pmic-keys.c             | 48 +++++++++++++++++++---
 2 files changed, 70 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-keys-1459ceb071f4

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



