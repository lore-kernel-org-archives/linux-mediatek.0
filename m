Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95E6606A693
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tp50dB3C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Md+kerIH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cej1uLZbbNpXRfqPHa05kiil1I0lfP5nW7/VXJUB7Go=; b=Tp50dB3Cp213ILE3SEnvyJ9ByS
	qJmtOc7sQhWBlwCc5lH4tCyn4QeM+gHkmp4QGgQDQQlda3QQgdJrsO/PdRAsLCh18OSRXwmYYEAWj
	puN9Zv8SG0cWwV+SPe7sU3GXSPd8xpxVzyBzTvcurP9FXT/L0OWHyd+e6v/4SegSg6l+IFOuaaYXZ
	ou2PcXIhgjrvoxks6urw4HQ86lClCSxjErcBrJPkvQPpSIjjHyyH3wxBWP9Ii0rg8PAvOjSo7KOyf
	mKnj0crtNNSxUjovaPpxJbCm0SdhbKth0PvWMZ0FRdRTtLKX7rtO/QgMOtJrdij2xJYE/kdl1V0B/
	ih/JlAaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6s-00000001CcV-0BPn;
	Fri, 18 Dec 2026 05:02:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6q-00000001CaE-1mXt;
	Fri, 18 Dec 2026 05:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9D7861244;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=FVLlD6Ox/ZzSo/sr2+Xuuh720ikmSOYEvOGasqNad1/mIO/yHleta6ylJ6b8olDB3SM/
	 BJGXyk9mlxS0SEvTLun2Rjc9Hgw+jN+fIrJ4fHREfyPpk18EN5DRhDgxLsb+xYNYJ/q9a
	 5Rk5zzfKOzUpPfXmaJ+Ayksq6jt5L1K5mD6f/gM9Jgf0KPmk91E4NdVajfQfLJepH7W6r
	 r7E3gAPOqPfdMyUsF80zNeLE68P5GmVsfdgpNonUI90VphXvQxwNrcE7iPm3iHH2UhtJY
	 foabTFZdEr30yvgi3tzCwDYTdiealtxmCLINkVuYi5vzKekfRpZKu4zY6yH/m/WnOqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cej1uLZbbNpXRfqPHa05kiil1I0lfP5nW7/VXJUB7Go=;
	b=ZAh3rSvcD6hmKpcyKIkV/0pTV7gfap13PjP2K80Ynz1K3AW2x6bB+DdgMTrqjNKtlGko
	 ftZiXVQdhbU2oGmcC5mc2yk1dqdjxbQfHNzT3hQXycLUpUKWJqQelk5LR6GnAXDs5OguV
	 27fOe3NPgSC+KHqvAJhlkQW1kn6ACGdJxREB6ciLDLy5qL118gwWrbZsDp6HTRSvxR6Kw
	 CiPvFUaLAPtZ7EHixi+lQwUUxMBzNqmBs9cVscUv3A9hLtb4Ny7K3Ith9BfBJIxe8IJSy
	 Ae//Dh3GwJa21as7ACjz6KhM+GIiafea4EF3NP24DSOxuAgr1fBtX48TqNGImsloRrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CC4F1F000DB;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=Cej1uLZbbNpXRfqPHa05kiil1I0lfP5nW7/VXJUB7Go=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Md+kerIHyEDSYXunnKoFhxK7FdD0VtG4P0LtGZWeLLfVRBLxT4yaB0M9ilHDnGHfe
	 oOeOCXjDcj3WmvCugRDtQ/w/WgXOLEsirCGVoCJ+fqdhJSpOZfkwn/y5ABzgbBevZ1
	 IXCnyryQ0fwBIc7MKKqwcMDTOszG8VJqqwn82Y4B3v+9k9V3EErqltcmFk7gbS19EN
	 170hZS8HtaBOfYGZCE5r9FOq3R0LtOk7uoMXwKkG2gNLuW2ykUcZPZ3/9IvzF44a5+
	 ZWZNRyklvMM1Ye2fEf+d1Un1goj6NUQkz0Q8XPOSOBqCn7eRnvPeKBodCL4BhgSRc5
	 30yhnBmnDC3Ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28BA1495E3;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:08 -0500
Subject: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=1066;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=gPJ5Pn+1071L5aQC4r2o+3U60hSv+LYzxIxYMvgSg6Q=;
 b=vqgcUop+WIgaGyJYogwPMn86YEMz7GrkLM+8oQ9RxogA/X/aH1TMuSiWEJNfFvzOfPOrP2u0o
 hok3JUp6pfgCegwdOrgWLOvzmsbMXxGTgN1x7aff+1kUK5AO2dVT6Uc
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: jimmie.lin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haipeng Lin <jimmie.lin@gmail.com>

Add a standalone compatible string for the MediaTek MT6835 (Dimensity
6300) TOPRGU watchdog.

MediaTek's downstream kernel does not define a TOPRGU reset table for
MT6835, so we do not fall back to mediatek,mt6589-wdt because that
compatible implies MT6589's TOPRGU reset lines.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index f9b725592c27..7673d9b4346a 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - mediatek,mt6589-wdt
           - mediatek,mt6735-wdt
           - mediatek,mt6795-wdt
+          - mediatek,mt6835-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8167-wdt

-- 
2.56.1



