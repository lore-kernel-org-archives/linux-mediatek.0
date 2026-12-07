Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA45606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kCuOYio0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvagyJqV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=; b=kCuOYio0BmvLI9JTdmbceg96z1
	0vLSQfHyWdnxSkT+5yDceDEaZ0eDqRdtR9uKoZE9r7huX1bojpYuSKXDyBs2R/yp8uZ+2opzphKsk
	EJMVHmFdniGSOqnq8shFvfJYD8KGOVfo5prkbtfjeBs/6zeuEuzlwMkgdgcrd23UXVVmviKTGoPRc
	/nYZ6J4npKuMP2IdVJhw/9bh0FwbhCBLx8qbURnPK3T0VxPk9C4ZxQKgwh2dzwD8J0Znt/nMK7PCB
	WreLIZcwHVLF2lzFOuWTRSHakjqPQREDovdnzjiUk2W7OVQBJIU7fkDNgNUPf5UUXkrg+M+CZPfJT
	+EaHSVAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaj7-00000006Dpb-3Ph8;
	Mon, 07 Dec 2026 15:34:05 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaj4-00000006Dnz-41Pt
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 15:34:04 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1230441b3a.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 07:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657642; x=1797262442; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=vvagyJqV5F3SC3VhP226+xemSk0ufhlxW5t55EYEVHa91o2bDn5b9PjDHPAA9PvB4l
         7Zrimq9RzDvefgZok8odFg0CK5f4PDQl7lUkUNycqiTOqKO5pHlQ/Fls2euahXdsWodq
         hhZntDBXM1+GktvsiFnxMatlMoXOCyPdeX79izeCWfPFGMBTW/FipNIG0XiNyQlePYjl
         pcpli4fw4J5o9FZVkTYORLBXpv3W1IxcO2bV6kvraWn1CDbOwoZQ4GIwHzREVhbSWM83
         4iXDDWovSwAqcVuRSMQCij0KBe1WcZSRNcdhAOtS12OY/glV9GfYd04A+d6b5tk7xzLm
         hXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657642; x=1797262442;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=cKs5Qv7FRQQgYlfjPLiDN1eZ/hZPW4Mu2oh7YHnHGZEfPhfFUCimrpozEIY2zHlOrc
         Nq6qUDhw4ZIbyfbGTlbvW66FIc9oTqHS/6hclyn+5Rn7Qd2AX3pwkEbjXBM7Qm2ywKEB
         7WuqUStMAD0Up+Kqx/4x4rtxV96uTels/bVxSEGen5nDHEjjmCL2VQOgMb9uPuxvM9LF
         PJCCnDkxTrYfgyFd0SCzxHvjEyVal8X/DmBWTDg+amcX5qnapo7a6v79v+dUphz23GC/
         7cA+VBtWOVwyGf9vkdezu3NVed0baKdnS2P2z3I7A+/F5O+Qz2EVbh2Mhie64WpXAEZF
         rDLA==
X-Forwarded-Encrypted: i=1; AL+hErFKu7GqcI3ZusO1waRsgs+H5sOL+oX7NraaLwarPqVMMb1rk53HWaxAfyTp26L5vtUcujB89cV8+QtkDVFa4w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8HuwIRcSzRUHL4lmWWXz/Md88cHkKzOryN0eGC0elgOZUg9ymp
	uSXM2Hy1f207Qjrao4QzX+AV1l7Dc1/ULu/Bm83OczCTqNJ8lWaLRJjL
X-Gm-Gg: AZFdTZcy6m+Ykj7sbCtFMbTdPDp2bGaDNpoBxipZn0ZeR3m0hcAroYy40iiqBZewN1W
	Q8jcUEsd0ij4d4cNGOdAHqV42yo8YopxVromBvoGi870vVbxQe9fbp7LrxyAYfRkecnZlx98gre
	nsC3ZJGJQNyvldGzb7ENnsyaZwPLARuFC9cvf8UuDlB4Pc8FPIt1bqaTvXd9lQBKsB/iVakS5Cf
	UMXYJPiH+nMy/n63d27k9h+AAnFYhs2pr0Yvf9op6SNaq+mfMk+KVOxQ32zaKTyNc4YXHDqdeXi
	WejmGTp2RqZ/zmZRxSE9CbjmYUYvL6kLK6zzm4UOlwAwiaFty9kS3C4wM0oRHNfRCRUhbsz91Ue
	lXvA330jn4DVZ33TRWrogQwGok8YFraqPxX3j83kz3bQE6WBkLm8MtJYcfiOd7HsefM687ovKvX
	Kv+p3fmvMXwmmDKix6lBlkywiBZyoG8XS7SZ4otQbp7DcIdbv3UL+mtI+fjug5yZOE8DQl9aIY6
	cX2L20tGDy1aywps6BujiU9Rr/J7gKe1IsLUvPMgD1awN8mcyWBsq2hMsHbUGMCmMqsTqUf0tNx
	uP0RwcrCBzmMtAxOgGJVNc/SlYQqUqzX6u9mUHnz
X-Received: by 2002:a05:6a00:4fd4:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e21e8e273dmr2723722b3a.6.1796657641710;
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm6209542b3a.22.2026.12.07.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Subject: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: Alex Guo <alexguo1023@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:33:55 +0000
Message-ID: <179665763555.1182088.8020433850367911296@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073402_993623_6A4625DC 
X-CRM114-Status: GOOD (  11.20  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

mt7530_port_fdb_dump() walks the whole ARL table and reports every
entry whose port map contains the port. Since MDB support was added,
mt7530_port_mdb_add() installs multicast groups as static entries in
the same ARL table, so these groups are also reported through the
unicast FDB dump.

This happens whenever a multicast group is offloaded to a port, e.g.
with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
snooping: the group address then shows up in "bridge fdb show" as a
static FDB entry of that port.

Skip multicast addresses in the dump, as done for b53 in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").

Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"): same
  subsystem, ARL table shared by FDB and MDB, fixed with
  is_multicast_ether_addr() in the dump.
- 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
  "bridge fdb show""): same bug and same fix shape (the seed of this report).

Other DSA drivers have the same pattern (qca8k, ocelot/felix, netc, dpaa2
switch are separate reports); this patch only touches mt7530.

 drivers/net/dsa/mt7530.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..c89c8e7334ba 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1776,7 +1776,11 @@ mt7530_port_fdb_dump(struct dsa_switch *ds, int port,
 	do {
 		if (rsp & ATC_SRCH_HIT) {
 			mt7530_fdb_read(priv, &_fdb);
-			if (_fdb.port_mask & BIT(port)) {
+			/* The ARL table is shared by fdb and mdb entries,
+			 * only report unicast addresses here.
+			 */
+			if (_fdb.port_mask & BIT(port) &&
+			    !is_multicast_ether_addr(_fdb.mac)) {
 				ret = cb(_fdb.mac, _fdb.vid, _fdb.noarp,
 					 data);
 				if (ret < 0)
-- 
2.43.0


