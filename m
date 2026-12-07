Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460E7606A334
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=itHTH238;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/SbG7lF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=; b=itHTH238RJaUt+
	vizVK2d8Qi51CDoYScSRTyFh6jHclbiLjbDb0gHxwpQIE9zmF+r5haYht/vCQFiqAjFA+bCRZg6OX
	VCAENPC1mhJNesvbvlYv78K+rztBhA9Kh1S8tKe0Z6UwiQKbGgt3LUspC/3Zt+XNMnZVGEUHfX4K9
	KHkFq+iTedYcElUCNBjSProifY7gtjBo6lBpLXMBDL9CK0hcbFuMQ47jnKdDRHokddRM2ToY91Son
	I5v02cK6O1h+qvG9Q5xrSD3NaQBn6LyXHlu2xnp/wKzRpeyGj3/j6c9O5+MVkIhcgVSGH3hGOX6Mc
	a1CMKtNEwKADLsFjaiUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXYB-00000005XwV-48KI;
	Mon, 07 Dec 2026 12:10:36 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXY7-00000005Xu2-3pkd
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 12:10:34 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38431138772so4614425eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 04:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645431; x=1797250231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=u/SbG7lFWXPm1eO52anWhrN579MH83ki7YLIYIainXB0njf1a3ClJa6OBeCnw7LgAw
         HtPfqL6NZxQeR+SD/TIjZIP1UEQk9tSxw/aH/7Q9mCQnEAKiPD2agwSVczhHReVt302p
         MFkFkFY4GL70cIxQpKNUyCi2zRLj6xbbCLuG1g8FDwbx0D1osZJycFZTbC/eG4kTyYHC
         H1RDsDvjBTeGpoCXTGPuyoDgEzv/gKGIiz116lakwhhlGBflhSikIaBG7kkPwiesZtgd
         DFxqdm7wi24p/YzktQmRtyWRHLbagrdnpvfOJh21EqWDx0VC++AFTbQU7dGW1QP73YLl
         JTdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645431; x=1797250231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=TvRpBIUbvF0y4ARua8fDUgepUSCNRTg9vU9HsDSpC4HE7qdTG/+15eJo+NUjWmcVXa
         qDsroL82eNwR0F/6yVLy8iOQCKxDj0lKgnAT2r1uFRsCSwDk83DnTgo9AeZ0zsyxZC2b
         1V7Yb2AGMuGzY/8VBNlTxKO5a7AZo8Xyn7dSSop1R/FJLPoBSe2DWuY7TUVTSMu/TT67
         EKL6HlI9JKrzkKrfjRHR9+6UM8TUX1NOhm6Fj82jYDAqpO1koWUgE5UF/s3ZrmoGzhoV
         mFjZdJ5ezF3+CbXb6mD8t//CQtt0YFXAGPt5QdZA0fP1q36iWVzHteYl7NhK6tUi42ev
         D8/w==
X-Forwarded-Encrypted: i=1; AL+hErHZVky64XCGf0rugo/WFD3ZHZcYjlR/tfSQZNvSSsO0pVq8NhVanCJvZW/njqnIO0NZUOsiQk6I9trDnBfvjQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEAizWLjNDAdneOelJ5RO77/U5rWVolmcNZv4Ez6nqBpqicqyje
	zkBR0pdaqvHJu9/725MqHH7hmiCfhbpFbGOUPftg0RkhqFsy0wymbsUR
X-Gm-Gg: AZFdTZdD1PFL5OX9YdlknD6nO00quIzmoqTYcPo3giTZ0r5N7Zgv5xYZdGUlZ2meTQV
	ghVLwhfGXJGVkBDYOnNQXEJJpQylfAjX7qzXcUxa8kurgQ3dYg7E/4oXuG893O+YwLnvuzL4jNM
	IoNZO2ss9lM1qcFwWAWpw+OA3rbiw9mh7p1UMF5+87aKPBWzbQ43IjQ9/kZC+0iwEQcKEyKkUKK
	nuRkFrO4vVD0X7e6k7zR9R43vr9YCKo2GYpNKJw4U7AFkC5tatkpJ3628YSed33Oy7LxhWQL5sd
	4ek2J3aD+QICyon5wpS4qJhkmnYOc3lSNvk/EtHA/1MClecUWlwc5403ud6yW86v820LuYruPhE
	UFBTDJlg5GGtBcmd4v0uDB4tMYeYwbdn/jqKENfZYRQ8IW0SWBWs0SWa4oayk5V6/yUUn1UX7hK
	MlCk6aPLWd2bW53s0UpyTdrHhioJpGmZufubdkMGABj/0sBwLo5xqbRnyjEdd1Uv4PmGiM8kSMB
	6mB5CHScX8aVRdMw4m9a/aRJIY87Rt3ovRmIfhYYwvENyaQ/6VIrAXn5kOgGAwlLQhz0JzUFJgB
	v8GMfOZ30s4=
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr10510934eec.11.1796645430661;
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 2/3] net: airoha: npu: attach a coherent pool in the NPU window
Date: Mon,  7 Dec 2026 22:09:54 +1000
Message-ID: <20261207120955.88611-3-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041032_099836_A0708767 
X-CRM114-Status: GOOD (  17.83  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. The coherent buffers allocated
on the NPU device are all shared with the NPU: since mt76 uses the NPU
device as dma_dev, these are the NPU TX/RX descriptor rings, the HW-RRO
ba_bitmap/addr_elem/msdu_pg/session buffers and the NPU TXD buffers.
On a 2 GiB board nothing keeps them below 0xc0000000; they normally
land there only because of early-boot allocation order. With low DRAM
reserved away on W1700K the SoC hangs right after mt7996 firmware load.

If the NPU node has an optional "dma" reserved-memory region, attach it
as the device coherent pool so all of these come from the window. The
next patch moves the mailbox buffers to coherent memory as well.

Unlike a restricted-dma-pool this leaves streaming mappings alone.
Packet buffers are passed through to the WiFi DMA engine: on W1700K
with 96% of TX skbs and ~20% of RX page_pool buffers above 0xc0000000,
host-path traffic and sha256 file round-trips stay intact, at the same
throughput as without a pool, whereas a restricted-dma-pool (swiotlb
bouncing) costs ~22% of host-path TX.

A device coherent pool has no fallback once full; mt76 and the mailbox
use ~10.7 MiB with MT7996, so the DT region should be 16 MiB.

This patch was written with the help of Claude (Anthropic, claude-
opus-5-5).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Tested-by: Daniel Pawlik <pawlik.dan@gmail.com>
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 27 +++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b1118..00f4e30550 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -693,6 +693,31 @@ static const struct regmap_config regmap_config = {
 	.disable_locking	= true,
 };
 
+static void airoha_npu_rmem_release(void *data)
+{
+	of_reserved_mem_device_release(data);
+}
+
+static int airoha_npu_reserve_mem_region(struct device *dev,
+					 struct resource *res)
+{
+	int err;
+
+	err = of_reserved_mem_region_to_resource(dev->of_node, 0, res);
+	if (err)
+		return err;
+
+	if (of_property_match_string(dev->of_node, "memory-region-names",
+				     "dma") < 0)
+		return 0;
+
+	err = of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");
+	if (err)
+		return err;
+
+	return devm_add_action_or_reset(dev, airoha_npu_rmem_release, dev);
+}
+
 static int airoha_npu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -729,7 +754,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (IS_ERR(npu->regmap))
 		return PTR_ERR(npu->regmap);
 
-	err = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	err = airoha_npu_reserve_mem_region(dev, &res);
 	if (err)
 		return err;
 
-- 
2.53.0


