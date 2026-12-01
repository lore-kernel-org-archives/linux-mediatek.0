Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DD2606A320
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 14:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GBp8tGRA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9Ik3YEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=; b=GBp8tGRABwo/9cBcsw7ajtuntA
	3/bUIhc+lrRLsmfg4izOckkcrDL3RR7aa1nXBC3dLSWZfvaK/szfalMFS4pYXk59XJpFDnmaf5Hr8
	nne11mCC5gTTCaLf44yhF4mcWLJfmLOTXNr5AfBfC+YI1ZrKebwF48N85vEYJNFZ7X9O52dzW7wfD
	SQAgaPhPj/z1eYtEso3XJOk9NM59O6dNvbZ0J/aSQd0e/APWTg0faZ2c4Xb9ThG9ZpiWhdLZFeN65
	faa+bseKcHzM738tbYE09s9dehyBJ0WjkS6ZWH4vG1aO0shcTX3+WDvzhV0AmwfiXIPbIVU7p9Dab
	tfkYVgKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHX-00000008S0a-388i;
	Tue, 01 Dec 2026 14:56:35 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHU-00000008Rzz-13aX
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 14:56:33 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f02ee04378so92245765ad.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 06:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136991; x=1796741791; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=;
        b=h9Ik3YEUyqwEdIM7N9Ol6xVikkKZ2uyTU1H/oY2P97QX8SQON+PEr4JO+w7rjO3ieB
         a0G9V8rEOEoxzQ9uOi5IWeJ/0JR5ih9zclDQSInP50GSLIToItwdkjVUixHW/x0TSd1M
         noUfiSkH/HyQViGxIUjsoLshafanuYKVd2hNJpG+/PCcEse9sJVZ98gDrBV7oHmtsNX3
         f5LAcM3tZ3nJgfYvWW5KSbsjfxJozwEN2x11kJ7mTldxe8irUKzgN8YgODvewg7pXCrs
         79Izv+d9zNxZ09VZy1T4pDc1+OZPGfTBi/IECt9XlFcr3oAbcINPWRQY5822H6TEiy7c
         atmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136991; x=1796741791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=;
        b=HHo+5c3JujefRR4aJT421eqV2GsXivoP5PS+ItxWJ5aceopNDIV27vMOvxVfNtN9ur
         0DwA+yJv7PiBUgvIrCehJz3rpjUA5Hn2sJFE9TCozm7KnsBU1QJKh02/I+WYh+nio8zz
         IxPcrMdnUx2+yZKOJfDfkC22YZGaQQA70gX/vUsZFGwC3+0vzR95LPaaMFqPtjbgPzxx
         i2DrawHTgBhJ5aoZG2SYKkedr2kK0dl5GdlBjkRpC26T4dQJRYg0t6NOfazR8rxshKK3
         NPMxSGMkfYMQrg8cyZpO+4PlTDSAHH25mrBf+Sv6nAUEFdWLn5bgelBhst3nn6Agkx1G
         15vA==
X-Forwarded-Encrypted: i=1; AL+hErEOLoDqG8BUSG1vf6LHVKJc5adD0RQx1NoC8j7T4pSBRAliiD9RRRulia3TlSalaaTbJ7ipHAA2wjUto7gqOw==@lists.infradead.org
X-Gm-Message-State: APuU4Z96SCPt9q7qwCbX9oAJzcHsfINDZNWwijxiPbK6BTLjOtV7xYSa
	s3BC5WloMdlaiSI0ynHEBSfTqa0qT4tSU6HrM68WTl6t0kAC2+kVul58
X-Gm-Gg: AZFdTZfzuQ39T3eTEtDDY+8iJGbYfn/MSvhQZceaeUW1/w2MP7vY/1PYuhTjK8yr8c4
	sbTJzNDXmniU7v2KwgtCth2F7Lr54nil+hLIIFDEvyWhAH6q542Pht7XUGTXYZa2iru6Y1qQlSr
	vuzzQrcBYaYxbDoH/tRs8WLSBbwQLgHnbtebMXKJ4AzE+Jvw/aKphSNUrj+P7wYjv2EbE+oBwGa
	vg6RpBzrqFSYXi5sw9jm+2pYWcNHRyfSbzRbfqo7nyraRL/keNXnpzRhVTDN11gwUAX+cG4nIt/
	ABsMN4wtg0OQc+EibiZ7JRUS1NCGxbosyE6RsKgxJL252DNrWlLwsy2Ysrz8FDxYQW0zoBwJObI
	sDH1DucvunPwQfyndDhJgtglYKSf4f8N6MkXFDJz1mE+ZqN2g+vW18maWibPF7Hiy5tsNr+7IRi
	y7MtOb5AtAbmbnZ/H7RQTl90QJ6xJZIG99yz9bk+Kt804vqu8BzhXj3nYA4gwS/tUoDpws4Um81
	/CSkCTWc+tSUMEGPRfnDRyIO/a/LFTLcnG9278pMlxlWV0XxopFZAZo0nmyFx7lowFTrKzxkl1D
	WC+1Oaz/Z5XnN3oFmxSs73Mas1t9dcS7saAE5x8ihA/XtVUdhYQ7SvZINbmnn7T90tBsuGBSdg=
	=
X-Received: by 2002:a17:903:2a86:b0:2f0:4168:fb28 with SMTP id d9443c01a7336-2f04168fde0mr497994165ad.27.1796136991362;
        Tue, 01 Dec 2026 06:56:31 -0800 (PST)
Received: from localhost.localdomain ([103.214.60.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm128737935ad.49.2026.12.01.06.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:56:30 -0800 (PST)
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
To: lorenzo@kernel.org,
	linusw@kernel.org
Cc: angelogioacchino.delregno@collabora.com,
	benjamin.larsson@genexis.eu,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	Vikrant Yadav <vikrantyadav4802@gmail.com>
Subject: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
Date: Tue,  1 Dec 2026 20:26:24 +0530
Message-Id: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065632_293606_A2F906C1 
X-CRM114-Status: GOOD (  12.03  )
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

The parent IRQ was requested before devm_gpiochip_add_data(). devm
releases resources in reverse order, so on unbind gpiochip_remove()
tore down the IRQ domain while the (shared) parent IRQ handler was
still registered. A late interrupt could then call
generic_handle_domain_irq() with a NULL domain.

Register the gpiochip first and request the parent IRQ afterwards, so
the IRQ is freed before the domain is removed.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
---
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


