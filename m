Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FC9606A687
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 18:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NyYelSxd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdTvwDL/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=; b=NyYelSxdaLK18l4aLXESI/tUuD
	iHnMFWgjl3SLh9Vw8oEWo1AG0XQx8Pzto4OsntfB+SC82yUISatwzWsD26NbSIp6fjvhOytr+zqyo
	x7ZdvCjhcdhwczxXJMaXUXeTqD+f/77JsJWhAIJViVYDVHxLMhphbFhD+IjYht2oygGDrllPYbiAE
	IjGMO7ynjysJPUIpS4kQJBbZtzJZKEFt8XlIBDXRbfc+sOMNw9+oM+248dCNpBMCpiVPFVZeS7MSY
	40tWKFpjYALj6MsQYr4zMMQ7toneALKIgEM+I67KopPRvGyPaTVdSEa3ruNGVPU7HYg3w+10S0QBh
	rIwQ0c4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Lj-00000001gXW-1P37;
	Fri, 11 Dec 2026 18:28:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Ld-00000001gVT-2IwT;
	Fri, 11 Dec 2026 18:28:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0203605DB;
	Fri, 11 Dec 2026 18:28:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797013680;
	b=XVNGnZaKG8ecz8SH4D8xQfwBYuz8tHIN0dqS2QVUzetw/JsRBrNbihaMoSx1pap9S3Xm
	 dmL+5s7hiPIAUbqOp9mKlQfiXTz0aEzoouC+arL/Iw8UMaucynZDucOGPzcbOAFHLXOss
	 B+Nt+BFP6p4kIeq4L+LuPdZwhh+qvG6k30SvK5iergzejgk6G/B4RF72eu2Md49xn3NZ6
	 9ptIah4ZPzbbgLkukR4ST94Iggs1QN1zH5YmVXp+cTgZh7RjZtpN97ZnS1N5hd7OcdAl1
	 +5hDEWcNuGR8U06L/QnUnnnFGiv/AX6UO6YVqz7iufT7hYQFz2PrghKx4YYqcdYo+rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013680;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=;
	b=B/gj+3wrc5/qljc9CHo8PXambGLsKWlzNuUvNNd1emijWeWLbEpAoAhr8QOqFVKu+opY
	 wY9WcG6SMpQy9QkHkTMXf5kUu5MeHlLLRCMWRrNt5csukdsGBAGBww847Nx/pJN7q05Fb
	 WYGJUdzcCUOkS+fs4IsNa0cE1jWn6dUMQFNqhjn3gjMnKOzwj4L9N1m8nR3SJ9j9MOzDp
	 9IrvQhxwzHEdS6muCkCE7ScE3RGTCuw3WBNfTWBCHOLdetCQYwWTIrg6PP6ffmnyfVc1y
	 KzowW2agg1Ia6seVAgQzsaU/LLl9moRy6R1TMDjLZmxEasAIO6aWnmse1tQiHf7nvcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0D621F01562;
	Fri, 11 Dec 2026 18:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013680;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WdTvwDL/nwpGj5yU0EiEAJwaDKGxW/OMn1CMQSLjD+qJvgzRFVBlifeabK6v5Msdz
	 FrAUw5RLEpqk+t4u2FaKi/IVnL0S0A2744yyn4/3r19CrlMWqmiCX8nGWno1CLIwI6
	 r6xK9bMfcWS1M7nRTBh7UZ+CUmSUOWpO0LHRhJ6Tfz0JlFezFcg+ZB9ExtGfzf0wP5
	 xXgOIqQJTWn8zrOetdYWUwPyD9pOZW8oRzscB/smt6CE1nGHHoRUwoI+gEIQ/9nluk
	 TBBW9mmq4JTl3RvxlSamkhA9QQ6QrLIT8Kcg9eLhZv14XP0P+0QEILzdFNNtZfYCIA
	 LwfD9tNxRBNQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6854B529A3;
	Fri, 11 Dec 2026 18:27:59 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Subject: [PATCH net-next 0/2] net: ethernet: mtk_eth_soc: fix the PPE's
 flow accounting setup
Date: Fri, 11 Dec 2026 13:27:59 -0500
Message-Id: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MywqDMBBG4VeRWXfApHihr1K6sMmvHcQxJFEE8
 d0NXX6Lc05KiIJEr+qkiF2SrFpgHhW536ATWHwx2dq2xhrDS545BPAiX3brpll04sb1/dOjGzv
 fUklDxCjHf/smRWbFkelzXTelaH13cAAAAA==
X-Change-ID: 20261211-mtk-ppe-mib-counting-5c883de7f7d6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797013679; l=1567;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=QAEvk4gmPOmcf2HHdabgbVn6VF0aBtw+2aPGzo8Mkeg=;
 b=MF7DE/FPv3KbDye2hTHnJch/oeFG5l2m4oJW5gzdI/IpmC4uGLnB+XzTuLuGuI2KLSV+OfcJB
 ApLsfBmkmmPAC+q0j9hK9qy/PR2yZ8/SSDvpcGvF1qYzMBH85JYaz0j
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: coderbri@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes to how mtk_eth_soc sets up the PPE's per-flow counters (MIB),
both dating from the commit that added them, 3fbe4d8c0e53 ("net:
ethernet: mtk_eth_soc: ppe: add support for flow accounting").

Patch 1 turns on the MIB counter cache, which mtk_ppe_start() means to
enable but leaves off. On MT7986 that takes about 150 ns off each packet
the PPE forwards. MT7629 is untested: this driver counts flows there and
MediaTek's own driver does not, so nothing yet shows how its cache
behaves.

Patch 2 sets an entry's MIB counting bit before the write that binds the
entry rather than after it, so no packet forwarded by a newly bound
entry goes uncounted. That race has not been seen.

Neither has a user-visible effect beyond patch 1's latency, hence
net-next. Both were found by an AI coding assistant (Claude) comparing
this driver with MediaTek's SDK driver, and the patches and their
messages were written with it. Each patch says how it was tested.

Daniel, I've included you as the author of 3fbe4d8c0e53. If you have an
MT7629 board, a test of patch 1 there would settle the open question.

---
Brien Oberstein (2):
      net: ethernet: mtk_eth_soc: enable the PPE MIB cache
      net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds

 drivers/net/ethernet/mediatek/mtk_ppe.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---
base-commit: c8324f589658aa5e06cb8aae62324e6616d5de1d
change-id: 20261211-mtk-ppe-mib-counting-5c883de7f7d6

Best regards,
-- 
Brien Oberstein <coderbri@gmail.com>



