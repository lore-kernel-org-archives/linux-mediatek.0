Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BB2606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSiQ4M6F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Ddl05J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=; b=RSiQ4M6Fbq3Nwg
	IJXdtz/kP9RDEMxRYrJlLqOUX5eB3vFgTHREMtqYoF7o1y12pQ/o8XUNdNBm7H37nmS7YEjQWlnuP
	KEmptCun0DQefKBvrd1soPq50pU4tgNxqFP6xUoPdCBq7DoxEMBIL2Cd0pX9/2GVZM52pqsSFfi93
	wBTTvO3vvvg1Bm6tON0ma9TMwaeIm0BJFOK8UmIRaF5uE9hw9cNmaYv9sg99tIZPWeYKFTFT2mJsQ
	K+I6a9+EkokIHK79wjONIRfSwb7A48dj4mli4OL2C8hbnBvddweH694dLubFNNBMlAh45fYlZkD5X
	BbMTHWbURqFxrPtfrj8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhur-0000000Ce0W-0c7l;
	Wed, 16 Dec 2026 05:51:05 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuK-0000000CdaH-0Qme
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:33 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-4af81963f35so936283b6e.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 21:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400231; x=1798005031; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=;
        b=Q7Ddl05JU3WSptNVXaz2MelerYdLWV5wU+2ATg5UW9pFzbZVXzyU9qqzKgFNh+guS0
         DJI6g0ADocfMbJeWwxn9HfuD7m/Wn42A/LxOs0umg6Ehzj6+jmHSJBys/YCEOSP7hHOe
         fMHgHXOb8d46U0cIYZBEGtut9W+Z15/2oJEygGNVOSeOYllbyEGFLjmMSFuT/h8QbaHf
         Fo+Z8uys+G2ATrmHs0MW7JqELivO99vg5O2GKQz9wTNXvPn9pXhrrc1XBFIHHpetvRHF
         SAgrehAAJzAsLAZJxPno3yhxtxlgCVks/g8Vix5uC2/pnoqCbpCaaIxhQol9zwzdvhfF
         9B4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400231; x=1798005031;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=;
        b=is5oJNa5s8oTAb/U2xjpJj+574uWYOjWUfZInfBYLYi27Xw2LtjyX7EDXFKnJm5AcV
         3xYaHx40fPYn+mYoCu0AQan71grFtR09h9QjmUq39Ed6i4OF9lK1IAttEiIikDVI1DSn
         g7ZUKcK8QDhoovt59ZMHtfv5z6+KxLkbmpI6OlQV8uEpn/l2HsEsr3mbdGD3N7jXTR26
         TRBu63u/K8Oxok2UcBKzG/SBczcWfZi6/FQowWYWtwt0edQL1fTDxzja57roqS/VpGYW
         8alfgR4VU/Y8DDez4Op+aeq/GfcLNNubfSks8BfRM38XFwfO20ZLq9MAnXBFChI1Kc0+
         XBsA==
X-Forwarded-Encrypted: i=1; AL+hErHsEfMTXqFWKVmS61kO6964I/f4324cIWxJ97N2km3hrsjQrh3Jqov7mG1JacR0vJ43TD3RbGIE3cm9bq++4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGXV/q5Ez+wakqYFuQrwBzx5ZIMN7xkYbMIg/pDO+LGBorOscuq
	XTDyE58j59h4HxB5RcD/f8/yISp95NuiXtil9Milq2pgMs2/iDJTxIMGSC6rWeN6TdY=
X-Gm-Gg: AZFdTZf/kdWA1IUNj9LRXlAw65unLSkB1zCRys+E6arFd4/9VMOEBp72kIfxF45dqoD
	+lvb00H0Moi3yY0Nwvk5SjVgYaBujH52mZD77QOY/Tw8M8E1Cd5qsk8Wxzlfo2dydGk6Fp243Go
	03kVLNeluM00QGlH4WSRVVdyM1TTO4qZQ3EZLmSjYTzpP7pz1LS1uAlEY61mkCTevwtWof3dzpd
	S9KoKkgXWVyeTm4lBmn1Zsm+lH6QkCUHS6epu4flvNfcFFfkZkq/gDjI5kNpqXgGkTQM84H1ARv
	JGGssQCGBJyGwvvYfeIBmk9VP5AL+Fpdu6OnbW1b02CFqDD5kHUQrtGmSRvSGiyG92gLq6DvoZL
	FHdWaAe+CZ97JsSmlmU9mu4ZX07Nt/TfNAdywzrYhmfNdxdCHu0v+h0nNHwNGRyj4rQtF1B3Fk4
	kNqYVk0i8nxemjWg51SWtG65xz33/AFx5TgpHdbyqHpfZQKcpgGwwhpNj8Nxx0w/z0MC3EVkD4V
	KRDVuf3UeSwlMUSwiDdna0nhJQXK8lxfylm/GMfvg4VkJPqdH5xdfRa/fFPFKglIOWXxb1KfGam
	N2b8fVgQsojPHQe4mRicRdwiy7ADzaCAEoEKAILOmQYxy5Kf6/LVRY5w4HxTfptvaYOiusL1q/a
	TKhGrirXexIX8wemezD+dUTpSY6rjrvMIun85/EigjHjP5iBTyzUU3nKeEQLzQlAQOjapJaeRIZ
	EckUoq//Xxd4uIOw63LamX9fINhEUjJhovtTVNfZjDcoVhgV7JDFJ8BivTfejT8ChzsBrgeJwkz
	093GXcQiuFK8VgYbZDFmEZG
X-Received: by 2002:a05:6808:1908:b0:572:75e6:1d0e with SMTP id 5614622812f47-581d978b126mr2219669b6e.5.1797400230893;
        Tue, 15 Dec 2026 21:50:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:15 -0700
Subject: [PATCH v17 6/9] serial: 8250: drain canceled TX DMA before reusing
 its buffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-6-24b663105f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_215032_168192_02D26FD6 
X-CRM114-Status: GOOD (  25.34  )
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

A write immediately after a flush can overwrite data still being read
by TX DMA. On ports that do not wait for cancellation, a late callback
can also consume bytes from the next transfer. uart_flush_buffer()
resets the FIFO before calling the driver, and stopping the channel
asynchronously does not drain its callbacks.

Reserve the flushed FIFO through serial core and use the existing flush
worker on all DMA ports. Keep tx_terminating set until the worker has
synchronized the channel. Return the mapping to CPU ownership before
releasing the reservation and waking writers. Reuse the existing restart
path for RS-485 direction control, runtime PM and OMAP register restore.

If termination fails, keep tx_running set and leave the reservation to
the normal callback. Account the completed bytes without advancing the
reset FIFO. During shutdown, drain the worker and release any remaining
reservation after unmapping the buffer.

Normal transfers still use the FIFO directly. Synchronize only the
occupied ranges after preparing the descriptor and before submitting
it, when the provider can first start the transfer.

The race was found by inspecting cancellation and restart while preparing
H616 UART DMA support.

Fixes: a424a34b8fad ("serial: 8250: Fix TX deadlock when using DMA")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   4 ++
 drivers/tty/serial/8250/8250_dma.c  | 136 +++++++++++++++++++-----------------
 drivers/tty/serial/8250/8250_omap.c |   6 +-
 3 files changed, 79 insertions(+), 67 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 38cd4613752b..56b139bd43c5 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -12,6 +12,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
+#include <linux/workqueue.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -61,6 +62,7 @@ struct uart_8250_dma {
 	bool			tx_terminating;
 	bool			tx_paused_for_flush;
 	bool			shutting_down;
+	bool			tx_flushed;
 };
 
 struct old_serial_port {
@@ -382,6 +384,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d031848f23ea..18c7f53eba65 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -13,27 +13,48 @@
 
 void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (dma->tx_terminating)
+	if (dma->tx_terminating || !dma->tx_running)
 		return;
 
+	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
+				UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma->tx_running = 0;
 
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	uart_write_wakeup_if_needed(&p->port);
+	if (dma->tx_flushed) {
+		p->port.icount.tx += dma->tx_size;
+		uart_xmit_unblock(&p->port);
+	} else {
+		uart_xmit_advance(&p->port, dma->tx_size);
+		uart_write_wakeup_if_needed(&p->port);
+	}
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
 EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	struct scatterlist *sg;
+	unsigned int i;
+
+	/* DMA reads the FIFO directly; its occupied ranges remain reserved. */
+	for_each_sg(sgl, sg, nents, i) {
+		size_t offset = sg_dma_address(sg) - dma->tx_addr;
+
+		dma_sync_single_range_for_device(dev, dma->tx_addr, offset,
+						 sg_dma_len(sg), DMA_TO_DEVICE);
+	}
+}
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_sync_buffer);
+
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
@@ -131,13 +152,14 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	/* The provider may start a queued transfer as soon as we submit it. */
+	serial8250_tx_dma_sync_buffer(p, sgl, ret);
+	serial8250_do_prepare_tx_dma(p);
+
 	dma->tx_running = 1;
+	dma->tx_flushed = false;
 	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-	serial8250_do_prepare_tx_dma(p);
-
 	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
@@ -155,11 +177,15 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 	struct uart_8250_port *p = dma->port;
 
 	dmaengine_synchronize(dma->txchan);
+	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
+				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 	dma->tx_terminating = false;
 	dma->tx_paused_for_flush = false;
+	uart_xmit_unblock(&p->port);
+
 	/* Only direction control and TX runtime PM need a final idle IRQ. */
 	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
@@ -167,58 +193,31 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
-	int ret;
+	bool paused;
 
 	if (!dma->tx_running)
 		return;
 
-	/*
-	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in serial8250_tx_dma_callback().
-	 */
-	dma->tx_size = 0;
+	/* The core reset the FIFO indices, but DMA may still read its storage. */
+	dma->tx_flushed = true;
+	uart_xmit_block(&p->port);
+	if (dma->shutting_down || p->tx_shutdown)
+		return;
 
-	/*
-	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
-	 * holding the uart port spinlock.
-	 */
-	if ((p->rs485_start_tx || dma->pause_for_dlab) &&
-	    !dma->shutting_down && !p->tx_shutdown) {
-		/* Keep the divisor latch accessible while cancellation drains. */
-		bool paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
-
-		/*
-		 * Cancellation can suppress the callback that requests the
-		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO. TIOCSRS485
-		 * can enable emulation after the flush even on a port
-		 * without RS-485 GPIOs.
-		 */
-		ret = dmaengine_terminate_async(dma->txchan);
-		if (ret) {
-			if (paused)
-				dmaengine_resume(dma->txchan);
-			return;
-		}
-		dma->tx_running = 0;
-		dma->tx_paused_for_flush = paused;
-		dma->tx_terminating = true;
-		schedule_work(&dma->tx_flush_work);
+	/* Keep the divisor latch accessible while cancellation drains. */
+	paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
+	if (dmaengine_terminate_async(dma->txchan)) {
+		/* Leave the reservation to the normal completion callback. */
+		if (paused)
+			dmaengine_resume(dma->txchan);
 		return;
 	}
 
-	dmaengine_terminate_async(dma->txchan);
-
-	/*
-	 * The callback might or might not run. If it doesn't run, we need to ensure
-	 * that `tx_running` is cleared so that we can schedule new transactions.
-	 * If it does run, then the zombie callback will clear `tx_running` again
-	 * and perform a no-op since `tx_size` was cleared above.
-	 *
-	 * In either case, we ASSUME the DMA transaction will terminate before we
-	 * issue a new `serial8250_tx_dma`.
-	 */
+	/* Synchronization can sleep, but the caller holds the port lock. */
 	dma->tx_running = 0;
+	dma->tx_paused_for_flush = paused;
+	dma->tx_terminating = true;
+	schedule_work(&dma->tx_flush_work);
 }
 
 int serial8250_rx_dma(struct uart_8250_port *p)
@@ -344,23 +343,29 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	/* TX buffer */
+	/* Normal TX uses serial core's FIFO; flush reserves it until retirement. */
 	dma->tx_addr = dma_map_single(tx_dev, p->port.state->port.xmit_buf,
 				      UART_XMIT_SIZE, DMA_TO_DEVICE);
 	if (dma_mapping_error(tx_dev, dma->tx_addr)) {
-		dma_free_coherent(rx_dev, dma->rx_size,
-				  dma->rx_buf, dma->rx_addr);
 		ret = -ENOMEM;
-		goto err;
+		goto free_rx;
 	}
+	dma_sync_single_for_cpu(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	dma->port = p;
 	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
-	scoped_guard(uart_port_lock_irqsave, &p->port)
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_terminating = false;
+		dma->tx_paused_for_flush = false;
+		dma->tx_flushed = false;
 		dma->shutting_down = false;
+	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
+free_rx:
+	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -376,7 +381,7 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
-	flush_work(&dma->tx_flush_work);
+	cancel_work_sync(&dma->tx_flush_work);
 
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
@@ -392,7 +397,12 @@ void serial8250_release_dma(struct uart_8250_port *p)
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
 	dma->txchan = NULL;
-	dma->tx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_running = 0;
+		dma->tx_terminating = false;
+		dma->tx_paused_for_flush = false;
+		uart_xmit_unblock(&p->port);
+	}
 
 	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 6bc147769682..a8b8ec7d4f06 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1189,16 +1189,14 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	serial8250_tx_dma_sync_buffer(p, &sg, 1);
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
+	dma->tx_flushed = false;
 
 	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-
 	dma_async_issue_pending(dma->txchan);
 	if (dma->tx_err)
 		dma->tx_err = 0;

-- 
2.53.0


