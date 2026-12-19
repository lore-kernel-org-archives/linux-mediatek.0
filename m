Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D040E606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 04:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJsZP2fL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ij1Cq+nE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIvVdjSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=; b=qJsZP2fLKKcQqY
	gT1X7SnWbIWljJTrr05bFW7nCKpppDH6ag+Ze6FTQ6KRUofADGEjOsdqELE0P8cZk6NzYRiFXTTMK
	rlhVxT4QQWQsO5WiYoOoGjHEO2Z8oaio9zkGXO94p9SIYOwDIlmHVRzuTid7NoyRFndorCA/iVNIc
	pZJ+e8rn/bIlKweyP4L0dgYcx2gkwksQqXMe84Lo3me2nQGRA3Z78E4cXm/0dKXe6AjbVvfmsBYkB
	1CWO+77jwLjOHvih5BH7WoXzkZDjN5JfNWTfYfve0gq+19mInq5oYzbDwy0CbQpvYngFa568N7pr3
	K7YkP4exzXlDDXl8CQWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemBf-000000042Ii-26g0;
	Sat, 19 Dec 2026 04:36:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8d-000000041Sq-3vOV
	for linux-mediatek@bombadil.infradead.org;
	Sat, 19 Dec 2026 04:33:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=; b=ij1Cq+nEn9LQVBwR2PV52BFWdm
	NbPRZ1Tw3B1Jpd1KPUrscVQ1G1tXU4ase6ao2y320eJjJxU044VYuEwDYvpY1MO1RSn75Ko+aDFaG
	LA8NKva3t7t50ZK3+JDZYhBHa52JPnPpotbj62fmZNZSf9+zTMc1hiJzUhcGQS0+KRiMRBQ9ti9PM
	lw9euOwfeFJBAOoXk11XCy0lfN8YKowi3KvO2QUblAyxFH+fdK0VEngkBijGLP1I81wef59JLs83E
	KxQZLk2J4WRY5nYQlPoiG3z5nrq2DnDkZgf9xrdS31KThpI+YnVFFcJTpGic2XRNf+kaOWb7VQEdG
	U/f7HyaQ==;
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8X-00000009Epb-2laB
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 04:33:40 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-721201be263so1714400eaf.3
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 20:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654815; x=1798259615; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=WIvVdjScZY9c+flgMOhZFrFn7KCPMCa0woxyc2gcR4d4ivMl/6xVdux5p30OOcoVkk
         PxKUkaWlz94mFgG897Pi5mSISn+Q8K7C3Uctu3D1qO6mI17FkLjVnzRpPeENkiNaf0Rf
         nMMTcCdsRJrLEO3U5g5dvEWjut/03dQnGoppXC0RuYKyj6gmraU03k799iRfp4w10DCB
         6dK7PGUaLh6u5tZquLj840gADha0mHQtTO5fN3d7/s7B1okj92Z8N0Bg/2ViEtBPurKo
         5iiisjk6gZZG0WvR5RBKzbY4QVq3yBs5FhDcWXltSSHmrPqhphPdVo5/fZYJ38KvJko4
         tkqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654815; x=1798259615;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=vxMyk+2rrp/gPavLGcFayrJ5ucZUvxTxbz8rgXU8ESYlrMBW6D/Mo/rsjSMv83yQZ9
         SwsqF80yThF123b4ZUX1+ux4EnmTRY23kgY63/gsLhbc9tKbHBBFyR0vvoOrtq8ddm6y
         QyRw4dsdXHPqVLvIp9aytdGl7Xt68PPm26Jk5kpaLGHinNGOAkW2oX5cnudAvgNfiveH
         W02JHbXjobU/1hpZS/sIep7CjepHK+jui/et0FC8u+XJaJD2s1rBTlzopK9RfvHDupP2
         5HPQYROt4/14sZFk8ov3tFFy9KbVtCEKVfc/a4zEDu5jZrT2dzSYT92quk/v9uVOy6Va
         mPoA==
X-Forwarded-Encrypted: i=1; AL+hErG5yubYpTuXmZbL46ryiMQadEw+FQaFvvGjiemWwI1DQgp+ae0upl5Dg2OOHpVb9//ZyYQ9uHJ12HT1rmvrow==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdh/p0vzORqVoq3+IrpIles+7JotdIirWJN2u69s7HXiHBkBUi
	ncQqL67fQdl8GgB5TpYdh0v57otIwmiGWmYT2koMoZhdagHyaGBoany+
X-Gm-Gg: AZFdTZdb+MQpcXZPp+AcCBNN0Ht1zNcx2uG65XdngpPRdsZTqad0ZCw33KgC+Tft7do
	2saI4MPrMWWW7/0VnHn4QIQ8E+lzT/3VZ9I3P8xwJUsaszYFO32nkreDBgozt0abOQdsO5kdW9J
	8UmrWoDpMNywi7al7o//++3bgf7h7tBV3ur8q18bDN+ucWEi12EZnAuF8tk+Lk647dFiyCvbekR
	7sPfnqhvsld5V2d1928ALDg+nAuk7EDGWDPvxUtWtUaHWlFn2nhmUWV0voaXwyqQydwyB/cZoBA
	0cW9gjTaj/mfU9o+TddaBwIBM89LTpgXTYra7JpOFlmVixVIvTEWQYrTbVzkOKSWTPiYwzVZ4Mx
	Loq6FheyTIgzGyMV1k6XlhTrJklHoEC/E1A1AbvPPPHLPHJ+veCOyytGGQgyZcG00Zl9mOVJmaT
	sDBOHlzK8WHMzhU/FDDNrxXm8OmQpxrprBZLOHG7hQmI192TRX2eqBfyXWl9NK0zzjNnyzRjpGM
	TeLU2C+09UaMZ17z4Jq92ZhTsu1PHyvsMSRqcpyhOTuoNEgJsc0+6t2QxW4O+kLdMdkzlVxpIgG
	kiKWpo5J9wF+tPT9GyjjawIC1MRpW/qr103OEChIkln8S5zKl4cxiXNMF5/CVOgOrGoN/F5w7A/
	UTN771KH3e5OmY9p8uu/uwH4UsWpvtpBEJzHY0OZUOXgxNrGDMB4bUeNEG9CLCOFawExWw0N5vw
	beWjYwMYYnmvbS65U0FBXHuSYkUxGJ4NeTPRIpcQFBLPoHnKs1s3chXrmINmzvCsJ6XJ0KoET6k
	A9DadHASVH0I2CXrjBknEFRIQ==
X-Received: by 2002:a05:6820:1385:b0:71b:78f0:73b2 with SMTP id 006d021491bc7-72ec6472685mr316020eaf.32.1797654814868;
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:04 -0700
Subject: [PATCH v18 14/15] serial: 8250: centralize RX DMA callback entry
 in 8250_base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-14-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_043337_697506_0272B895 
X-CRM114-Status: GOOD (  19.97  )
X-Spam-Score: 0.1 (/)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the same
module as the channel lifetime management. Take the port lock and
check for shutdown before dispatching to the driver. Keep the MediaTek
ring's private RX cookie and rearm logic under that lock. Handle any
pending SysRq after dropping the port lock. Descriptors
submitted by the generic receive path retain their own accounting.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 10 +++++-----
 drivers/tty/serial/8250/8250_omap.c | 11 +++++------
 4 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21cabb3109bc..a8317f0da451 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -27,6 +27,8 @@ struct uart_8250_dma {
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 	void (*finish_rx_dma)(struct uart_8250_port *p);
 	void (*rx_recovered)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -453,6 +455,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descriptor *desc);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d1db5a9d834a..3d4763c6c0f5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -221,6 +221,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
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
index 6aab0ff59a7a..e8eea38e039e 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -173,13 +173,12 @@ static void mtk8250_rx_drain(struct uart_8250_port *up)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 
-	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
@@ -187,7 +186,7 @@ static void mtk8250_dma_rx_complete(void *param)
 		mtk8250_rx_status(up);
 	mtk8250_rx_drain(up);
 	dma->rx_cookie = 0;
-	if (data->rx_status == DMA_RX_RUNNING && !dma->shutting_down)
+	if (data->rx_status == DMA_RX_RUNNING)
 		mtk8250_rx_dma(up);
 }
 
@@ -212,7 +211,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		goto retry;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -704,6 +703,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 		data->dma->fn = mtk8250_dma_filter;
 		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
 		data->dma->use_rx_pio = mtk8250_use_rx_pio;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 9381be0e39a7..7d4a28d3b171 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1022,16 +1022,14 @@ static void omap_8250_rx_dma_copy(struct uart_8250_port *p,
 	tty_flip_buffer_push(port);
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
-	if (dma->shutting_down || dma->rx_terminating || !dma->rx_running)
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->rx_terminating || !dma->rx_running)
 		return;
 
 	/*
@@ -1128,7 +1126,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -1630,6 +1628,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->rx_dma = omap_8250_rx_dma;
 		dma->flush_rx_dma = omap_8250_rx_dma_flush;
 		dma->rx_recovered = omap_8250_rx_recovered;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0


