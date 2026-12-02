Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB288606A325
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 13:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rlad3DGr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zS6BAnKk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=; b=Rlad3DGrc+63a9BN32leMjGXxz
	mNLGUuzGEBmhX0l62vFTQFMREgBDSW3lI13h44uEDO63XClDoapzCEzuAVhTE6zhCKoJfLNSNPeym
	gM0/7ITC65pODSDI/uNKAOsszzKkNAPikRvMPE9lR0kF2V0DOUiwOxbnfg2amQOwL95VEzZdZtzT7
	02YwWbHZG06IM4khjy9xjPNeuwhrJ4phyQpRtO0pjifXr7viz0H2PCAnaLeVWAwl4aMNWNwPx5aoI
	5149nyI80mbgmUtzmCNdG1+wr6uHYs7+CScijV+YbKFX7Ohc+c91UztEgBeE0ZalWNfyWj3fGwhMb
	CSS94bMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk59-0000000BYjV-1TB7;
	Wed, 02 Dec 2026 13:09:11 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk55-0000000BYj2-1TZy
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 13:09:09 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f04e3bf46dso97109695ad.2
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 05:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216946; x=1796821746; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=;
        b=zS6BAnKkEFqZ0mvn8oIPrepz74G/oD46pBcZ0cRsV3fULyw/tCXfa2jYH9FXCV975x
         CmNBp6O64LZtX9frkhgiAZ/pz0mnaqAdpjaN4ogYQPu+jc+HuCiVDMAABfMD9/W3zyBR
         3dmZCuHbdh8rmXVtNW61yKGPslh818tpSx5kwC/kLxlNRPvOBGJfHfa4+PP+a2md2DDx
         iKzSo7QkAD6mXwXA8Kq9Y92KEjSDH+IV/5J+axWWrzY3y5anpCyJynhFedupldbbu5WA
         l7j1YSQK7Vqd+4ex4eZxJhKIOYeTyKpTJokQ668LZesDRbeJo+Ql3h0CuTBcVBXpSVZL
         IRvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216946; x=1796821746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=;
        b=cc8+oifYyjOymspExfk/vUifRLerHTJUU6Jn1goVSZD9N7ROe4lmXGz5yKTDUOWMFl
         HRjG/PmtdUSeYDWx2nkSB14koFZz5U7s+8K2SaTh9OqAaMu0jzeIJsbtPtqlHgSPJ+hx
         pXRZq7jcNDA+JOVw9/uiVVd+sAkYJgRuCXG8ICrtOA29t17SsaSVLQxQQ4f8dPZBV5xk
         c2FJqAFC9DFMLgBf6ikH5sUi+p9er4JdT0OZRcZklz7d/eqEa5022/vhn/RgSXQfTWoU
         tweyDmRl5sjs9zKMStWX5zuXjNQlz6uveFIyJwGaIEuEZjteBJfpiaMy0mYAnI/qYlEK
         qq+A==
X-Forwarded-Encrypted: i=1; AL+hErFTgcMsyxWybjahkXYNRvOrOPte0QnXbGZl72VbZu0qHDwi/DYcUtngAU1gJFYAyDP6VOSA+6B4vn+iTzTIYQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+lYsIYADkdVePNlOvyrv1DnV7J8d92hiZhjSfeae1k4fP1EonS
	YFqNyN21sujXAsrlguYxmrOdLO05HJiajqQB9Y0VXljkABcc2aL8Z6Te
X-Gm-Gg: AZFdTZc6K+I81tZIuNWIxf98GZ8axt7LwE90Ola2ezlFjvs0u7eSBEPbOtsj8dpOOM1
	SKLZ0w3wNcuhyLzCSOjCNGQ5Zmfwsg0FaGbUM3HfoeRHZG1Z4TCfMmRmKmef8MRqRv03PCYOZj0
	A47yojf6tlDumHrm/mzkyEL1l6Hz4hvVNcMCAJne/gwcBmDa7znZdFT3CvOa1rAR6e7Cq4nyIIG
	IFudImH45Y13rAAnV3itrifFxooqL5BpuOiPk/pz9huYaWArelGF5zUR8wC6I72YZ6Ohhh+Tlm/
	Gqnudo3OGTS7RQ1kVxxL4KKG2IMP5pjm6EcPkgwWOebw6nMez8d6jkTSK/QcH+y7t9joi0CPGAn
	jChKMXM8BGP8BOwYNbrDKEH4OUwzTbSif+gs2fYYAlNkFvoM+wQZF7G2gGB7TWNVjwgrtfcjT9W
	y6EM0VRr75YIXbXOU+6NR4JLdRwoM/UYVxYuhs7AXEMEvnhLg/EuEJH+cNZDIOkcOiyxpIaNC1i
	g+GtColoWFJ11wwD64clGndP2iskCIosyBumKLEF3m9Whqghc1MhDpLiLQaE9q5lDdaXbZ/3ohd
	NOga87o1oshuG+nfDaBU+KMNwO6NdVXcq36xUNlWSeYyakbvnLxC
X-Received: by 2002:a17:903:b4f:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f03f1cee2amr448935045ad.16.1796216946238;
        Wed, 02 Dec 2026 05:09:06 -0800 (PST)
Received: from localhost.localdomain ([103.214.60.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm204988585ad.5.2026.12.02.05.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:09:05 -0800 (PST)
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
To: lorenzo@kernel.org,
	john@phrozen.org,
	linusw@kernel.org
Cc: angelogioacchino.delregno@collabora.com,
	benjamin.larsson@genexis.eu,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	Vikrant Yadav <vikrantyadav4802@gmail.com>
Subject: [PATCH v2] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
Date: Wed,  2 Dec 2026 18:38:45 +0530
Message-Id: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050907_392396_41648423 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The parent IRQ is requested before devm_gpiochip_add_data(), so the
handler is live while the gpiochip and its IRQ domain do not exist.

On unbind, devm releases resources in reverse order: gpiochip_remove()
runs first and frees the IRQ domain, while the shared parent IRQ is
still registered. gpiolib does not clear gc->irq.domain, so a late
interrupt makes generic_handle_domain_irq() use a stale pointer.

On probe, the handler can run before the gpiochip is added, while
gc->irq.domain is still NULL.

Register the gpiochip first and request the parent IRQ afterwards.
The IRQ is then requested only once the domain exists, and freed
before the domain is removed.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
Reviewed-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Fix description: domain pointer is stale (not NULL) after
  gpiochip_remove(); NULL case is on probe side (John Crispin)
- Collect Reviewed-by from John Crispin

Link to v1: https://lore.kernel.org/linux-gpio/20261201145624.30092-1-vikrantyadav4802@gmail.com/

 drivers/pinctrl/airoha/pinctrl-airoha.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/airoha/pinctrl-airoha.c b/drivers/pinctrl/airoha/pinctrl-airoha.c
index 32d4af044ae1..4a0d31a6e08c 100644
--- a/drivers/pinctrl/airoha/pinctrl-airoha.c
+++ b/drivers/pinctrl/airoha/pinctrl-airoha.c
@@ -390,12 +390,17 @@ static int airoha_pinctrl_add_gpiochip(struct airoha_pinctrl *pinctrl,
 	if (irq < 0)
 		return irq;
 
-	err = devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
-				dev_name(dev), pinctrl);
+	/*
+	 * Register the gpiochip (and thus the IRQ domain) before requesting
+	 * the parent IRQ. devm unwinds in reverse order, so free_irq() runs
+	 * before gpiochip_remove() and the handler never sees a missing domain.
+	 */
+	err = devm_gpiochip_add_data(dev, gc, pinctrl);
 	if (err)
 		return err;
 
-	return devm_gpiochip_add_data(dev, gc, pinctrl);
+	return devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
+				dev_name(dev), pinctrl);
 }
 
 /* pinmux callbacks */
-- 
2.34.1


