Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1DA60A2601
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 09:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UpOg580s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rsb9k3Yr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=; b=UpOg580s9ZNnwJ3tpuTLyHXAt3
	M9Kv+Chog1juOmkpQTeF6XrAlO1h4lL11Cq+DgyX7hhEMvkyePtiN80CRa9GG5kD9xXAR+QrEZVyO
	ZE11DKhyZy3le5plUMiuiDtkkbcs25JQNmh1ZgfYDJKw1/pULtuL5E+yIp6rtjir3rq6qyIAbQprO
	a4opoADbBgTYF1Wjw/WlF4TO0bLWO8ipc608yt76r8wDkEYgrykeVBdAvC2Nlu1lmonY75nM3hr5S
	cUWCv9vxqCJbi6E0VwO2z6sU5kZg4dq1xkIrmTxi1EjvzoDUReZZWgaCTh1R10ToaNqkstl4ycLIP
	4w0dbMXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvtw-00000002JfS-1BoT;
	Sat, 02 Jan 2027 09:59:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvtu-00000002Je0-3tXh;
	Sat, 02 Jan 2027 09:59:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8F9C4187E;
	Sat,  2 Jan 2027 09:59:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883990;
	b=jemjRa8cwP6y7XRogRlnRvFSpBaJbIbH7qPnWXFYQ5xwcdw+e2DkRIG2+VBxqlRTvyyT
	 oIwxgoZ0P3GT5nXkFQophwPGAzZnG3QBY/Zl7EgsUbYR2tFozVGv1h3/4uwnFQJSHIgw7
	 SRyNX+uvhjcKd3QY35l30C5HccP/DcWu2QK+HaNs7RiSN9UacnhctzUyJjZna+bUPMdAT
	 Cou1A+uHcnqu8230MnXP7S2eNYOuYtsV1+tuPPoffhZ/fN7ccRNhMwwWKF+u+u9kc4ZB1
	 nUV4zpTLB96Dhq3l4A8Ctfe9U7qcMH/JP7ucwYEZzHrH68POg8DApTCLANy698EKoIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=;
	b=exmEYQua+69Zia5Ua4LB9fB9v5toG/qoAb/eWA7+glVjj/ihj01zi+FPXsWKaw4Fk4eG
	 GsEq4j/3tD1JdJm3WUS5m7MHqWFICgDXjxgrZpDJMtOkNwTi6KIbqXv80Tdju/EzU7j9U
	 9j88w5c8GeHu1YOH5+g23DHPTK6LMqvkn627w+/Uxm8lEzSUo+65pryAag0gTN1KcjH4Z
	 loIMBPSS0C+cKKr7Yp7J+t/ziVP3WNwRyXbf89ht7YX5CB3FrR/abuQZ8muoR4IkgdGw0
	 iBpmGhfZWf4nxvPfY5MUrLUdOtEtVMeD1e3nMs0flcuBl4UCsSrPCxKWz4I+4fou46A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D50831F000D0;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883990;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rsb9k3YrdIyq4GiAzq12EG57wauGPxm3r3Oz00XJyEK7oNJohHcFsGh3aY8XVr1ii
	 jEshQwu51hO9Cq6uYmHCDTzETKfIflOh+hqXQFV7ldAkzlZGhL0P95QNYxSUnojwhP
	 uolvXPL2r7RmjDTbsODTSqlFaNNmP3T5z4ElxmIQESHh8edfWoMxiBK0ccKg8n8+Gt
	 4xCMzAlv3uWk5tEN1Od9hP+bSYvr1BCbADKD6SZy2IMhx0KHf7q7F1Um23pJj9tRU3
	 zXPrC2pN7ZkvhvAQoDmzd4BzTArWHE0iAddFDZB6ayPkGtLXqkljAtdKqoNVeqmrWW
	 f02CJU5OAtmfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61EAE59527;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 09:59:47 +0000
Subject: [PATCH net v2 3/3] net: ethernet: mtk_eth_soc: do not copy ib1
 from an unbound FOE entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mtk-ppe-flow-fixes-v2-3-f1dba0cd65bf@gmail.com>
References: <20270102-mtk-ppe-flow-fixes-v2-0-f1dba0cd65bf@gmail.com>
In-Reply-To: <20270102-mtk-ppe-flow-fixes-v2-0-f1dba0cd65bf@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883987; l=2288;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=zUjrg29auRkcfmkomitxpUL21KtFJH5mKs7vWZM6l9c=;
 b=02EOQTZSGSi4E+XyN1wGXlTF/lTkUJ1EfSNyeqTf51ZQC8ocg3t2uYUSER+urE1fm63GSphmP
 +0rR0EInAl1Bl3v+30nVnAxZOQXLVZ0GTPjWuowDBFnpcoLs2uOi3i0
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_flow_entry_update() refreshes the driver's copy of ib1 from the
hardware entry whenever the tuple still matches. When the PPE ages a
flow out it clears the bind state but leaves the tuple in place, so the
driver's copy gets a state other than BIND while entry->hash still
points at the slot.

If the same flow shows up again while netfilter still has it,
__mtk_ppe_check_skb() finds the entry and commits that copy, writing an
unbound entry to the hardware. This repeats for every packet the PPE
reports, and the flow stays on the software path until netfilter drops
it.

Take ib1 from the hardware only while the entry is bound, so that the
next commit binds the flow again. Keep entry->hash, as the slot still
has the counters that were not read yet.

On a Zbtlink Z8102AX (MT7981), a 300 Mbit/s UDP stream that is stopped
for 18 seconds and started again with the same ports is not bound in
four of four cases and loses 1.3 to 8.1% of the datagrams. With the
change four of four are bound and lose 0.1 to 0.3%.

The same is seen on a WE826-T2 (MT7620A) with an out-of-tree port of the
PPE code to that SoC: four of four restarted 90 Mbit/s streams were not
bound and lost 20 to 21% of the datagrams, and with the change six of
six were bound and lost none.

This change was written with Claude (claude-fable-5-2, claude-opus-5-6).

Fixes: c4f033d9e03e ("net: ethernet: mtk_eth_soc: rework hardware flow table management")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 37478b5a53b1..90797e75dc61 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -612,6 +612,13 @@ mtk_flow_entry_update(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 		return false;
 	}
 
+	/* The hardware unbinds an entry that aged out but keeps its tuple and
+	 * counters. Keep the slot, but not ib1: the next commit would write an
+	 * unbound entry.
+	 */
+	if (FIELD_GET(MTK_FOE_IB1_STATE, foe.ib1) != MTK_FOE_STATE_BIND)
+		return false;
+
 	entry->data.ib1 = foe.ib1;
 
 	return true;

-- 
2.53.0



