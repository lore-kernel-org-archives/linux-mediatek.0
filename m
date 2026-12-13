Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E8B606A6AD
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jj4RzNG5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyvQ+Ezb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=; b=jj4RzNG5ZkwDgkFJo3eV82yhDB
	ex1/6tsgCmVSaUYhjNI5tAycBP2GJsCztuO9QUL9gS3skyOFX6SrmiSQU+//m6yELObRodNDCsU8B
	RI2rfmKnXHtNBptUWwWX5t4XJqUQS3j/PV8tgvANYSHV9p8nINtgB7eUaiTiTKQooCOJuht+l7z1k
	D9jZk5q9TSqnGLJBMMowNz/GRZhLFhrqTtYHc5GvoLTFZ4/88DSgSNfylVtTYL5t0WpbIQsNKkAcp
	sPJSbeOZNoquAdgUohmSGKqPe0PC2qIt0qsRzAey8eJT54pcDjLY2B07qaGUkiTEemCzZuBTbd6BP
	MmQ/pi5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmN-00000005LJi-1bDN;
	Sun, 13 Dec 2026 16:50:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmL-00000005LIP-1D5O;
	Sun, 13 Dec 2026 16:50:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10785443A5;
	Sun, 13 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180628;
	b=EEiLSse3OeeanQNFJwfGByPUmi7aaXzl9u1g6JMArQJ3f6DCp7R5/0j9H9h8AoU+rysZ
	 +xcYvwGc6JJA1A6S9FK0gYHO9OnoxPWqHVnmkaS1fl/QVLTXV+7R6MqVjquZGCBR+otOg
	 rO5NmP9iavyfbO3tABigJq1fpN1LiNJLJxI0abt+i7PJ6llt48Re+YRhaajq4IG0NlRXQ
	 Uyy+RJIoxgwqUpOtRyGJLr4EE1XKiny4mR9st1IbxbM4/+Lqjj1KoAIkaFRXlXyQUu0Gc
	 uJq3T6YOwwujun2m/nJE8wQxlYKc5d4catfSvkoZjDErQWaNouabp6UB2R+cFaTslGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180628;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=;
	b=YZsTxSeW6oAxvoORTXhUl9C2+ylVjbyKigAIip6rn+fIuvLLVaxx1uHToGGHl7EqrMCW
	 ce4lnsT4MsjrIocC1+2K0cxkf1gY13cAfA+NeY48CGIDeAeEkhxhFTCBq7iM3nPaf5PeG
	 NPzHR++Y4MzBPRaFWJ9lCCPY3BMBbd60DedNHLaNVmVKgeBN+HDkWqBefr5OxZwnCKPRe
	 OUeXtcFvgVcXD/AyAQZXTOza4z4ilm3/CRIOw/gE2WOjHX/dBfpumjYIEeYIpbvjy1fPu
	 t4b7POtvpx0dOk06zYlhTwEiYf5+i13mm9TBXZRamKANDb4IiE1j9/Z+22+aB/VcDDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C121F01562;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180628;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EyvQ+EzbgWawcHu2OMZwtbqf34shoW1rUsBQNQD7+UQeDdCemUn7g8ompEHFlymSc
	 CJSe01oOkt2Yd34g4WCZmHPnxXu/4rLI9Ysg4DnrIY84V145czVIO6Q/Y1hx5L2ihF
	 7bY2R8aXtXR2xsl+86Wczq443oZsKuNstbffItT/TYjYhne9e7l5tq5J+e7/vV/TpA
	 IiHiNYokL3AOVs2dwgowG4LXFqukxoUGfJuZFizuGu+hAo15vTxH0e4QWuPeHVobCj
	 XadYgRDMIiO83hkNwxyI3hQrZUUU6BXU4ZkYz0W1xlpaSSGmEdAD1P6dufrwmNH6YH
	 wln448HqsD5Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECAF75358C;
	Sun, 13 Dec 2026 16:50:27 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:27 +0530
Subject: [PATCH v2 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180626; l=992;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=AP1XgJrPCwKClPpP+cvYD4M6itidAuADkFLINoVqiHI=;
 b=wH17PtcB4jErFiPgXfUcuk38Se8f0E+5SQI/Iu7DUV/ht4phyEJTaABDuwS0y79/Ijh1KFxPS
 6Kqz+QZUwBRDFBoax5Z7IvBk0Op8m2+mZlTZmFPoUUcWH+IPOcrER2W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add a compatible for the watchdog of the MT6983 (Dimensity 9000). Like
the one of the MT6895, it is not declared compatible with the MT6589
one, whose TOPRGU reset layout it is not known to share.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..9dbb4717a7e5 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt6983-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt

-- 
2.56.1



