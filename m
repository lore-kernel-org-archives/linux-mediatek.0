Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED75B606A6A7
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4jCo1FRn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKqpms7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=; b=4jCo1FRnxD0jL26JliAWjeWD9s
	I53s7sz0I1OGRMEAMHWvhh9CdeyqaoUGM0xQJrPt6OCGLN86DGK3u0Kbj/g0jAGVe979ZMymtlxuE
	ZFYTK5XbTt557RKYc6TrUJTEhfRJ90ZmGPWV+zNhwgR0U5Dw3mC+OE15dM2t+SRYWS786W2nW9QPe
	uslLmd0O1IihU0c1jTziv2NBL0oQ/zkFCKM4m0EFVrVRk8zxi4613Ct8LlZgOnSvIJQhBwZIpmBjS
	77k23n7xR1hm0puJKrN35LK6hg35/laoJg5v3ijeVkGkajLmFAhxtKbrx+ZF9t7UaCSALUcEagAz9
	zn0ggrlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6r-00000001Cc3-39aR;
	Fri, 18 Dec 2026 05:02:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6q-00000001CaD-1Oob;
	Fri, 18 Dec 2026 05:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D27CD436EA;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=sN2CZXnOwmYk1HHLjkj1uVqv1J9SJ3mar/cicYVseZsJxt56+Shynn8dSHcWeWgUsmgT
	 Dq83DRCjs4tK5UugtOrjrif0kDSFLt0LU7bs1mvY8HLLhhZc5ZC6Q+ijcDR2dDCpQCGca
	 fUG5/C3UcjLcH7AH3Qro9GrljUBxPSuteX7rFXbduFFggbHF0FH7QgxK7cnBEkmFBwYLi
	 eY7R6H6GuT5kPMWmeNGklfTf+bY5KcxK4hJ+C63hFhjuA6dOLqcY9LaE4eoMTwtPvPGvl
	 tRjGTR74dpLcKR3ymp54B1c63uJaf75r0OoVmFTBWhBLqDePkAD6oiKmBcGGMFXJuRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=;
	b=cYqJhJHJQSbPNdB4QDNmdTOq+YjJnHaeXgjpQ6305s689PN0QzCHQ7Jt8/DuJ7EC6iFa
	 ktCfZpvL1Rjwqm83Zu7Y2d7cQ3+FKntAue1CDiuUzy7+vl36oQ41rXWycBx70SYu/Ewzq
	 qncwbkZfa8Fjt9kn8rD6ga6TPbAfi4X46wWs/agUODH9NeP38o1hxc3GiA4frBOBsAN1Q
	 dXGR+UJAN0ZhHIVP8EO6OU3JSg52P353Ru/Rn7bvdcXe/i7J36WKLcpKiByPUTXG7LZ7y
	 bCqadJwk2BuSSGeo1p0nFy1yuQGnY0MND5nDUcMQ2HixueZyhWzTZGUUPPxlTP7LkQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15FB01F008B0;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eKqpms7jcxrcY0UhMSPlxY49/BK8YxxbWi8kup9d6NblK2mmuxPzU8uQGwK5qZbz2
	 fQp7JmhoUee7SOhDhFFyOgdT5X3bZBYM7N687Tj59EsUN6TMGDWqpDY5AfebXu2N1e
	 2UZ2Rongiv6pufiei6H0EUNcHD9LNVtbVG2Q83r+uMBUPCTibniUsp2x9s4+RydTSF
	 tM//EwRolF3s3nV6KYsIffwOSQnar4KkKK2dwRXCGH+yDQEZV7NESvY53kTS4aGsT0
	 /iGBWbyjPh6NTUVcmeYXHrf4RW/D6JzOxcjtG9nR6myJzYEkfdzO3vNKMWJ2g+EWQ0
	 9hZG/4dghQV9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94790495EB;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:10 -0500
Subject: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835 system
 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=821;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=eAsnH/RRemW+pL6hhmw+qaxSpljwZVTIi14zyVL7stE=;
 b=/q2cOaliRwGl1eUvgGMjBX+iJZRE9v/RV5AqQ6OY2Uj3fRA2XAyPnuhPom2+IB+GZ+eDsIPuZ
 9rA4QHkRprADqS4+6FQ6N1TUV5Da7ew5wArq1b3loifwG9Wz0Qerg9D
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

The MediaTek MT6835 system timer (SYST) is compatible with
mediatek,mt6765-timer.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..d46878e6eab3 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6835-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.1



