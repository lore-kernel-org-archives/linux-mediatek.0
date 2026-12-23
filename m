Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E12606A6B0
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0eMn8gE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jve6j4n4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=; b=b0eMn8gE2YVeyBBo2UA70MRbQG
	HdB3eNEIEc0Bdssvb+57Q+9uc9sUpD2wlZ1edvw3J5Fjgw/ahmmuXWMekswi0OafA3PIf07iG8FDW
	yRHNbQmdnHGSD1DuS2ZdqOg+/7SwmLYynBRXMlrQR5q8teWV+Mtf+itT64dli8olClfDiXQr06Lwh
	oTdD0GId5Jzr22z2n+t2bL9YybOfJS0OeaTQ/jCRBE358U8qPHUa7OUUyoGrttzDyCDeTi3Avmbn6
	FQiBcw6wOy3f8mYuQS5jHsPNXJlMawljxVSUFRCZeRrEYtTEII997UT/IqBZaW4MbEZazjnxIeEUc
	AqCpzWAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000BrkB-0OCL;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJA-0000000BriT-12OI;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E29FE41B42;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=hiB2xxdsIcaoRflLBJZQWM4XFCkQ/HmLakPh7t7dGTDvRkgCeKtpWc6Zn20GB282ugc5
	 G89UNYE5usOCRuOOzPGVaqBtLdHjZKsYIXrT0GoSO+nbmZsGjNP1j+PZtUxqfE6jZtCOI
	 fn1iibOXNMNHJ5mNSnEYhYQWyWkfdakgqWSiHWH9Ov1LNwCiziSVM6t80XbX2Ngx3syMP
	 vXRagPRqBTqQV6VZ0PC91xZhJEqJtCYmozq3PlAAH9Cq6G92C1SIfdkUDlgC3RBoUYK0Y
	 fiPuX0iBM97D5TSmO54tjD35eIXfmVlriF12MWqTfuZz7UVdBl7BfGZj4EMbti+kWSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=;
	b=3LKX3N/MmiDTWD//ZJ/ENrnO2VJNzckOUAJwuIWD6wQvhMxv/7RnSzd0q/WUQWKbyP1T
	 mvT4znCB08DLZEFkNDnIBgJ2i/eqMQHSiwraMc7QaSE+5qelYKQClf3qgfr/B0R0X9OOi
	 LpW6PdSvj5kT/WA8riieUAeUk1qkefxxU6yMM5nedqL8PyIVVzNWoiK0y5twOdz4pENl0
	 43eJU9j3wQ8a9aOhJgu1vRIac1HadeM4xZJXoAr7fnr+4sMlB+ZNnb1hQpXppp3nioaH2
	 z8KBLb02GrJTUy3HQltJYVkDIYuwUgTqkY3ylNB8UPAuM2U2d9keCZeRAg1VH5jIysQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 039201F000D9;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jve6j4n4DVKiw8yqoKkfXEF/pL6WwEU0kMn/GxceTq1ncKz1OzqX2pcbgHUkfbT9L
	 SWNxo3aYgvO7rwXVKQa0xaminOXQnxGCAiOccjACrIP9uogt+YVS3CcxaKl8ZUiDI7
	 91JRUqhJn7hxf7sIU5Z3TwyUZyR244JX3jCu+y6Qr9H/Rjs6dfRjFNB7nLNi0lelKZ
	 toHcmIhFnSSZsBJ2GjHywhvULH+1CMxgMpUqeizn5CkfZsqOoFF3fEd1cIzjKlY1T1
	 UXZU5ZXWkUydnXnU9RXNrnUuhw803o1w0JMW7HMe+MOC+a6cGUjdwmpNwTb2RuLF0d
	 JMSrIyZ8YSdqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20FBD56C8F;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:16 +0000
Subject: [PATCH net v3 7/8] net: ethernet: mtk_eth_soc: keep XDP programs
 per MAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-7-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=4007;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PB8B2wKYYa6wyrfomE8tI1s5MpV7v9SSXlvS9qwM+SI=;
 b=1oYAjlYO4Eql3kKuyHL1kn523zGLwQmU+WkofEEmO3a9MLBSXRYm2KizJcqqWuy51XXLG//nE
 rVMtSIvlaTfDghd95/bM5GlBdUJLVLHfMyuL6nyv6n5e+zY0+dCztUW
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Native XDP is attached to each net_device, but mtk_eth_soc
stores one program pointer on the shared frame engine.
Attaching to one MAC changes what runs on the other. The
netdev core tracks a separate program and BPF link for each
device, so the pointer also needs per-MAC ownership.

Move the RCU program pointer into struct mtk_mac and use the
RX source MAC to select it. NETSYS v1 has no page pool and
cannot attach native XDP; remove the unrelated program
check from its DSA setup.

An AI code review agent flagged the XDP reopen path. OpenAI
Codex (GPT-6) found this shared-program error while testing
the fix. In QEMU, real BPF links on two synthetic MACs showed
the same program ID on both with the old driver. With the
change, replacing and detaching one program left the other
port's ID unchanged. The test used fake hardware, and kernel
selftests did not cover this driver. No NETSYS v2/v3 hardware
was available.

Fixes: 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add basic XDP support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 10 +++++-----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index f8d36e0271d3..503651209071 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2164,7 +2164,7 @@ static u32 mtk_xdp_run(struct mtk_eth *eth, struct mtk_rx_ring *ring,
 
 	rcu_read_lock();
 
-	prog = rcu_dereference(eth->prog);
+	prog = rcu_dereference(mac->prog);
 	if (!prog)
 		goto out;
 
@@ -3656,7 +3656,7 @@ static int mtk_open(struct net_device *dev)
 	ppe_num = eth->soc->ppe_num;
 
 	if (!mtk_is_netsys_v2_or_greater(eth) &&
-	    mtk_uses_dsa(dev) && !eth->prog) {
+	    mtk_uses_dsa(dev)) {
 		err = mtk_dsa_metadata_init(eth);
 		if (err)
 			return err;
@@ -3725,7 +3725,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (!mtk_uses_dsa(dev) || eth->prog) {
+	if (!mtk_uses_dsa(dev)) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -3826,7 +3826,7 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 		return -EOPNOTSUPP;
 	}
 
-	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
+	old_prog = rcu_replace_pointer(mac->prog, prog, lockdep_rtnl_is_held());
 	if (old_prog)
 		bpf_prog_put(old_prog);
 
@@ -4384,7 +4384,7 @@ static int mtk_change_mtu(struct net_device *dev, int new_mtu)
 	struct mtk_eth *eth = mac->hw;
 	int max_mtu, i;
 
-	if (rcu_access_pointer(eth->prog) &&
+	if (rcu_access_pointer(mac->prog) &&
 	    length > MTK_PP_MAX_BUF_SIZE) {
 		netdev_err(dev, "Invalid MTU for XDP mode\n");
 		return -EINVAL;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 2778bceeb577..db6fb55bf8cc 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1347,8 +1347,6 @@ struct mtk_eth {
 	struct mtk_ppe			*ppe[3];
 	struct rhashtable		flow_table;
 
-	struct bpf_prog			__rcu *prog;
-
 	struct {
 		struct delayed_work monitor_work;
 		u32 wdidx;
@@ -1365,6 +1363,7 @@ struct mtk_eth {
  * @dma_user:		This MAC holds a reference to the shared DMA engine
  * @of_node:		Our devicetree node
  * @hw:			Backpointer to our main datastruture
+ * @prog:		XDP program attached to this MAC
  * @hw_stats:		Packet statistics counter
  */
 struct mtk_mac {
@@ -1374,6 +1373,7 @@ struct mtk_mac {
 	bool				dma_user;
 	int				speed;
 	struct device_node		*of_node;
+	struct bpf_prog			__rcu *prog;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
 	struct mtk_eth			*hw;

-- 
2.53.0



