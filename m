Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6025606A334
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 02:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZkgN5/0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7Gwxg8L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=; b=BZkgN5/07TiJfwCv1VnQXwH9E7
	KKzs7n5v3OVHV/raONzEvXlyG4XHFVGL+gZDDDa1Q39YnHuS4KCro1CnpilsHZz4hceVOhYhrj53F
	KOFAb6beM5kD1pDRsjgz5yuDBmFsWMMgyomge8iZ20dEzceZMhu+CeZVSg+HPbVR1t6AdhiFaa8MV
	RlN40cksgff0/7IKku03XHfIDOa5UtW1W2LYpaPjii1zVAjrd2q3hx+zsXJq18fuJmvyEOES00Q1Q
	BziLlA3MdaxCZ40fycrxDDF1PlnajZDEwFF3mMnK8veYBbUYn5a5A97Ndd2OYEZEyaBHT1jEFd11t
	MAlyCQ5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7b-000000013wG-0VIT;
	Fri, 18 Dec 2026 02:55:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7Y-000000013v2-474k;
	Fri, 18 Dec 2026 02:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 171356062E;
	Fri, 18 Dec 2026 02:55:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562499;
	b=gpkkC+tSQvo/T8ZPC+k8tyzTsfFmrr6i0qA/JvgzmjB2t8/yUoXGGb5VENNmBHi03odR
	 iru+7/VEu4o85n1GoUVdGQn1GKk3rtejj4Z1+y5CAazFPtCYeey8L7Eh4gU1yWVfQNfkl
	 epFZIrJPHDjfQAVFzqyolD0MBKlwOCYJpJ2SsniJKdhfC0Sh3+o6+si/HDUbSjGEU75Au
	 3Qq5zaGXVxbaRn2OkAvYJg3XtdL/2+/MAjfD6sWjNUtdF2bm4jKNrlQNi0PAEqsURnIWo
	 n45sUaADj2lOSmjjPXKVf9+C+0P2EvjYPkNwVU7F+amYMBfC1z/MrzECf0IfR0eFmRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562499;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=;
	b=ul+WAfJRVGNAHt7wz/wPR+I/zHJQfQeekd2e8nauJqdV1Y6rK+1V/lxX3+N/PUTkROt5
	 7ZkSLwuFN8vYw0TNJZ/ekIJvKOczDKFYPy+XNCtSqqP0lu/BpO1no2dwmDo40tOrj7Zgl
	 cfp24UxcHzleRmJl5oHV/TL525lYw9xQZgXoD9DRDwZdWlT+N7OYhJf+zaKkVli8WivZr
	 FLsYxCsv6xSFS+3BeDwzX+0QhIXUyyEpE+WTxvSZJ2BrBGxrzoXDglSRIeLC99RgC/wYe
	 Oc56hDgdy+iyZNHzQkYt8LO/0I2BnYlATTwOaCsuOhMsKRgIQO1u1wyZg3U4LjBB2uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56C921F000D9;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562499;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e7Gwxg8LYJ4vCfBZPgHnsE2fBseZhQWgUoVQX3y7OLWeenDNt8EaxKKWIAeHYJ6Dr
	 bmDxx7ZLqEQMs9e9meojnkC+DojYAYNBrQQxU8N3gUZ2YSwFaTUa/XWFY5xjxMz05C
	 lDZcVQ+uT9HA7zLw5FXs6TNKSyjWWlLrLAhnftowVK7aWifjIerZNm9o3dprQP1V3j
	 1bKHVkG9eVMdkT9jxBymQCr+8dcDtt57uBgck8qQ8BFrEJOVOS7kcMXBg2XpmQZ/SD
	 O+BBjRJAsfrsYn7UyN41ZmLhTUR/ZZp2zTetw3plpGGGfEisVqZ03PFxpBJSgo3/ln
	 mwpw9IMUG6m2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D486242647;
	Fri, 18 Dec 2026 02:54:58 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] pinctrl: mediatek: mt7623: Fix and sort the pull
 tables
Date: Fri, 18 Dec 2026 11:54:58 +0900
Message-Id: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7RhaIj+uvIdhUdoRaoolnUI0h
 Ltb8AAuX/K+963AFCwxXLMVAi2WrX8lkKcM9KBePaE1iUHmshRS1DjGqpQFsg8Rp9k5jKpzxEg
 XqYwwua7zBtJ6CvSw76N8b3/Mc/ckHffcbgyWow+f43oRu/f/ZREosKlkUSSrNNrc+lFZd9Z+h
 Hbbti80Ne9R0AAAAA==
X-Change-ID: 20261218-mt7623-sort-pull-tables-e52ad1d0c809
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562498; l=1926;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=XrBarXgJ2f3jPvytG8omhXCUpfCkfyTdM8wDW9VzCfA=;
 b=jrU48SsRW+pKfwcvN2uzi+/CXkTWfKGUtHyG5QKxy8/iZZhRjWwQTQU2EACiYS5U6zxdkFiVL
 fJyF0fWBo98DBtIKZ5FtdTNWBrfYUggzWPvvCRgFTq8o/9zn2bd+6I9
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: nemu1.2500.o.o@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PUPD, R1 and R0 tables of the MT7623 driver are not sorted by pin
number, so the binary search in mtk_hw_pin_field_lookup() cannot find
pins 105 to 121. Some entries also point to the wrong bits.

Patch 1 fixes the wrong entries and patch 2 sorts the tables. Patch 1
has to come first, because sorting makes the wrong entries of pins 108
to 110 reachable. Patch 3 fixes the same wrong entries in the MT2701
driver, which is the driver that mt7623.dtsi uses.

Pins 119 to 121 and 261 also do not follow the PUPD, R1, R0, SMT layout
in the MT7623 driver, but there the SMT table looks wrong, not the pull
tables. This series leaves them alone.

Only compile tested. Prepared with the help of Claude Code.

Changes in v2:
- Add patch 1, which fixes the wrong entries before the tables are
  sorted. The Sashiko review of v1 pointed out that v1 alone makes pin
  110 write to the wrong register:
  https://sashiko.dev/#/patchset/20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com?part=1
- Patch 2 is the v1 patch, rebased on patch 1. Its commit message only
  gains a note that it depends on patch 1.
- Add patch 3 for the MT2701 driver.
- Link to v1: https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      pinctrl: mediatek: mt7623: Fix pull settings of some MSDC pins
      pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
      pinctrl: mediatek: mt2701: Fix pull settings of some MSDC pins

 drivers/pinctrl/mediatek/pinctrl-mt2701.c | 10 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 86 +++++++++++++++----------------
 2 files changed, 48 insertions(+), 48 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-mt7623-sort-pull-tables-e52ad1d0c809

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>



