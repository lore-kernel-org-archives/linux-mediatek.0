Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F9606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xvsoRS2P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Y+Hu2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=; b=xvsoRS2P9IZoMA
	+stbbffNL0Eb8JyxABtWsmYPpYPM2bN2r6NEeI+tkRwPpNW1BJyHMa9TlCHUyY+r2HGP4Wp/pLC+j
	ARxHypkc1X52rEcQeXy+JBcsVrJR1EUGeQnmukRAfsQX9mK4A/OxYZ/W0nZr7lIryp2TLTPrLc1ht
	QDF4nM7l4CZFjqnqjG/gzAKMpzpBfvN2Gg01rhq29TlgPK/fCiWH11ygpdDzHtkSXUpzwpaVaE07e
	+0IcCqhP9bZqBmkahp9A23pldDvv64Tep0H7PDZean2b0t0tCTgyPoUuS12TDnqCAyteZ+3l+c0ua
	3fpvl2HoMMKgKok0EE/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhv6-0000000CeBu-12Mk;
	Wed, 16 Dec 2026 05:51:20 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuN-0000000CddM-49Vx
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:38 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-483d290f398so795655fac.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 21:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400235; x=1798005035; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=Q7Y+Hu2HtKO9wEoluyYKjSwww1hQSX4j2Q9proVUB1X9xD8JT4XvtuOOOtZLyweiqm
         qTo0MQnmSRD3tQH67vXPyVERCL3r+FU2D3rl8t6FL5OmSTPSY1ENPnA+qLGf1SAJXum8
         ++NryJKmNN2xaV42ShfVNfRZwqYfLl2cdH7oqQG0kM3xRjraPb2MwuBs5V4VirIrNt9/
         wFozHF2sP8Bxq+q3sKH453UUQ2HvXieZd1WPxe2jqDOB+/LFRdvNMcPRLV+iNyudVsMe
         gDYfVGZ4ZXt6bEjEOVt8YQzsaU15ODnvnqeuY70pdHqRt5Vo+zI4Ho5u9igQK/nR7ipn
         WpcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400235; x=1798005035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=Bq9IBcBuc1u2rCtNiUMoQ2GoqMET3M/mtShglUYJNIOCDLBPQgAprwTLb7pLVq6g9R
         Z4Ktv2sdCfNb9M8gb2oN0ab9fqK21QD0UiOVd3NbDPa2ZFKcsiTgXDtrWas5pbqsRcco
         GPWnSdwU9yeJjQcGlUf4+KAAXtANqyOCqH3b/By5wR4KWdun1qKoPGyx4nwIXjYKvdeJ
         m+jbhrkCn3eklqr64/hbJepZ6yB+jTWl7Og41A99vJT7rPHfqS7BACQL7/JhaOBPI2Xh
         0MohMVNpi3Q6f41NEgXQWR7S6TefZ8AL7EPDb+NQ+05vBNFmvx7bAoqbEVrqTGiiiIG/
         e8nA==
X-Forwarded-Encrypted: i=1; AL+hErGu7la6Ldx/kCb2woKAdfVVK0J1mbC19r0mZlSJjpzwB8nN2zL1J26urHUqYooonkIf/cIAs2N3rZw1h5xMeA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGC0tqeyy0wuzca2UaZ36xn5iy3v0N7N/yreURRYpk65kkaoya
	auTyWtsR4Qy/erVr7Tfocn9/TVg9kZ6GUhjW7b0dTY/2eOJ5j8z7zUgk
X-Gm-Gg: AZFdTZfHtUGR725HyuiAaYBLbxTynCWCNBhynaKiqg6TK7aIbgoNgOsZeVWKdsLwYq1
	1jAdBiaLrfVVcNmnf8i2k6GqI4K6jDPg6/cgUx3duyu0bpbiVH3e5R9p0pOlm7lc668/mW3KCOJ
	KHvkyqz/txpcTKL3IJ4b9ZRARj12ZzXXt7eNcNaU7ZUgllU/ZJ7RHOMTSkEkQKlPAaroZfNMITp
	UMmoz90pE9xX3DRPnFn74tTSA7I9aA+1oknhtTMcCuGk56JDFPCMgUg4DZVLWGD5RQ6oHH3W7CT
	T8FSsfEXaELr52j9lpgAd3ZbMPvX3IgQuo9YGdPbEVnlFR6vuvJxwCDfrw9OmFFSTpPLfcYT7ew
	iSdfugFpMmnM4K/7MtUyRLpN32QCmy1tYuHNbo0xtdyXN6M7Tpp5JrmAzgT4W9gLYn0UPpjDnPD
	vp5f5eW/TnBIgDBN2DGAqzqPsX1duSSGEMofMSq269q6+Hie8QT3DHX7g+AyoPYLVPuC0kHY3Vz
	w9C8MTZz9hRoueChwhudWbiEitpee8bfJnCCVY3W7sNOQ0ACAt9BXMQ0WT26wrONDpq8tzMMv19
	ow4gDw/exhJxlSCY6ChhwkbnOGHgiIvvZNijO8II9UbK72haJHZsWVnw97nbKZOTUhgHZDscoXL
	ZXoD2lNm/RejRIGnKVtQ/yoc4mV2pAYkq+QDk+R3fOQEzejJNiNIu2CgJvKiaM+XttGqAlVkfWu
	OQKaQUGb+qcW22g+QRKoIEU4qP8tAmgcWbL5HKcNHD4A4lsyVg6xwQA3e2/Hg0B02udLDRAlyUA
	5U=
X-Received: by 2002:a05:6870:3189:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-508c5483cd8mr1950330fac.24.1797400234703;
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:17 -0700
Subject: [PATCH v17 8/9] serial: 8250: centralize RX DMA callback entry in
 8250_base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-8-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215036_098902_91C438C9 
X-CRM114-Status: GOOD (  20.11  )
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

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the
same module as the channel lifetime management. Keep the generic RX
callback separate so descriptors submitted by the generic receive path
still use its own accounting. Serialize the MediaTek RX shutdown flag
with the callback under the port lock.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 20 +++++++++-----------
 drivers/tty/serial/8250/8250_omap.c | 11 ++++-------
 4 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 47c5fd704af4..d3700b8cfd2f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -23,6 +23,8 @@ struct uart_8250_dma {
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -416,6 +418,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d53ee4d525d4..c9b2bbeae2d7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -127,6 +127,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index c6809c02383d..1fe0644aff14 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -91,22 +91,20 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
+
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
-	uart_port_lock_irqsave(&up->port, &flags);
-
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
 	cnt = total;
@@ -129,10 +127,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
-
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
@@ -148,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -217,8 +212,10 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
 		data->rx_status = DMA_RX_SHUTDOWN;
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -508,6 +505,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8b8ec7d4f06..208284ba01fd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -992,17 +992,13 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1081,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1563,6 +1559,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0


