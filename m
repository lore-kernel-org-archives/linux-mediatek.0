Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397FD606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 18:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0DjrVqQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM99eVDM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OTRrldutTlhSoBUgds1R1QdGpTuZMcnzfp5L5NkEsxU=; b=r0DjrVqQAVOJZ+
	aoIKhtB6/G16rR3K+1z6qnpt+VLfjQqr5xMTnWA+Dud75JPkcJELKt2sr4T6kaoT1ln/hXS1fEgD7
	8j+45MVmRGW6PwvcVUBFttTgys+W6qK6Q1q9tOIcq/x2Pln7gR3jkekiixliJsJ8SVVQr829bvVby
	eT/fVjLTxihcI0pxoLQz7J1Bc0/6re0h2RL6qHhRPNzc2zfpDEDSYOyz5FEOete8aZyMPDDUjwuTe
	Pn7nN6iuFwdSmhNB1vekJ4LI85a89I5n50mjiEvlh/VDWc0qm2LxRf+N1TPVPbklLPcV+H4igV+dP
	p9/QjAi4f1cin75/LnMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG7B-000000004Ss-3a8D;
	Thu, 17 Dec 2026 18:22:05 +0000
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG70-000000004L2-49mF
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 18:21:57 +0000
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-48ed0b68895so752688fac.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 10:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531714; x=1798136514; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTRrldutTlhSoBUgds1R1QdGpTuZMcnzfp5L5NkEsxU=;
        b=CM99eVDMHMjssu/euSlJBu+y5+CSqWh9W0l5rGsiqiNZoHohAfX2zz0wRwE1AvNnoe
         5KPWqGVItRLVJpMQ7/dEc/ffOAHZgcP2WGT2MUj4FhFS4SQrzm9u1x9R2OUtQSOQdLxP
         f8rBHE5IFvggOj/T8WZGEQ1dH+M6vCWq2Wz0zlwnOAnS3un2IVfgo3op5iKUYaAhj8zE
         1y1Kc8N3vU0OlojHtfDcR+t2aZbTRn6nKVYFKOyltSH1hXTLVdNn/yZOZY9I4wVdzlMK
         gxi/CSH2l80ddmpKuhdVyuvhDJJx69Y8fTKmy5Z19XPrErBpgApKTPvddyE5zecW18JH
         uY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531714; x=1798136514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTRrldutTlhSoBUgds1R1QdGpTuZMcnzfp5L5NkEsxU=;
        b=ZZn/+AfCB4PMlOzB/fqGXQpAWSchMGMPft14QqS5MSVZZWUZh+WNSS1CjooTgOYXnQ
         bPvNbZaef01tMjII0fqyjLAHHXNsOXmABk03uDZKYHEvWZPsAvXT9KzM3bIMVgqK6SdT
         1XhRrSdGS+jmGQQC3mbq6c/HVocJqJzTRemjRMj++wB0UKtlf09U7yqXM4GVn8rND9Hb
         p42gQyc/XrInM8jUiSQr3TQTna1bISFfvJKIdp56eqdTGfMvZfP7EdjtrnUDIqljHhWX
         s0KSc+v0EyYEAHtqCBgaMnS3PrOqUC8Y6M0v6BNVBE+Aj1L0IRfKigmWTwDN2XKfRlpI
         xAhw==
X-Forwarded-Encrypted: i=1; AL+hErFpsH+MfjF6DGX3uJDiKEsDqd+84mx/moGg7ixRrItmjjiRmi3Ukk3eXLufZzvYYmnOcjt7Nq45x9soA23isQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmmIcvNVCK+QSf4EyWokU6mmaXXAI05kB1pe9ueVrLOa6EUgGD
	HbDWAHwJgtPMCgAG4hIDMTp9AG1lI+6mAukQLFOW61OP3uaUB+TBIXzl
X-Gm-Gg: AZFdTZfanT81+4t+Xjg8GKT2EKRoSXLkn+uI9wmnVVQwK+IOTtd4sHZWumP0F+zoGhm
	qZcC0wbndaVUH3yLcbPGa3OKw4nDfLaiD5WtW6+8bEU8LXnSWWDwpf7t3bBT629ZuvJSEcf9Q/T
	4aGOyXRPH8irzqBz1XKm0fqmP8yJY3ks5q8Sm5ODRyUj9n9+x0Mq+zvPqF7QhIragbUXPj5Lp5Y
	7SeHBYD+bpujFu9JwJaAKgmY5cpDhxDIbfRYDGhevEkUOAvVAzlYqYuH4YVYdCQbEUiPQsgDTy5
	tBJzk+LUX6vP/AyK5wIhPVmNvKlsT6zyXzn+sLZWfV9wj5AmfAsBaWI229IgEnssqhQoNRV+ZK/
	Vd8KYPs4r7MsAsQCozbwPPaEJDnkFiaWdiepQozvsLpfio/E5pCxEvQp/QQu10cH8Ez90X9cQEA
	KZUOjA+kuEKlPaMgvVH5Lv1m4Mix1NCTjFqTYHHD8pWaXdI5qHAJT0S2XpwZjTdt+l9haFN2DLk
	JQOIdYxoiO6W0I5zNT7AToqIC+wNH2ynNm+prhlsPvWNvEiY6AxUl3bIoJAh0e+aSTdjfK90kcb
	h4udoSr/1Z4WZp+pqwUvWJWK1vikLDMqBhRqWOoyWxoeMf2j68B0KvOFS2Y/IX+uzJCYHTUDgSQ
	OFCl2OYOn0qcpk2hZ5Z7Qs0DiAQLNHM2GCIamq2biX6jhu6NsgIHciZGRsf6yOU8f/SPtM1AKDq
	nbLCzeQEW5KwLRNTkwPuFczWKjSgXTe8pEDoHTwls9PPf1moyPwCCCW/64W1MG5iU5054cB/HEQ
	LNp
X-Received: by 2002:a05:6871:430a:b0:485:d1ab:7936 with SMTP id 586e51a60fabf-50c8d171004mr1716512fac.23.1797531713803;
        Thu, 17 Dec 2026 10:21:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:21:41 -0700
Subject: [PATCH v3 1/4] serial: 8250: prevent DMA callbacks from restarting
 a closing port
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-1-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_102155_147381_59DD3A9A 
X-CRM114-Status: GOOD (  29.07  )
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

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock before releasing the port.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Account for completed TX before checking the shutdown flag. Suspend
retains the transmit FIFO, so leaving a completed block in it would
send those bytes again on resume. A flush already sets tx_size to
zero to suppress accounting for discarded data.

Suspend keeps the TTY open but releases the RX buffer. Flush an
active receive under the port lock before terminating DMA, so the
received prefix is delivered once and no callback can rearm it.
Clear rx_running even when a pause or status query fails: a provider
may mark a terminated cookie complete with no valid residue, and a
late callback must not then deliver the entire stale buffer. A
timeout handler that reaches the lock after shutdown begins uses the
same flush path.

On OMAP, set the shutdown flag and flush RX under the same port lock
used by the completion callback. Otherwise a pending callback can
start another receive between the flush and the flag update, leaving
the new block undelivered when the channel is released.

On MediaTek the RX callback checks the private shutdown state before
taking the port lock. Shutdown can win the lock after that check.
Let the callback finish copying the received bytes, but check the
common shutdown flag under the lock before queuing another transfer.

Reset the shutdown flag when requesting channels on the next open.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Fixes: 56dc5074cbec ("serial: 8250_dma: Rearm DMA Rx if more data is pending")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 31 ++++++++++++++++++++++---------
 drivers/tty/serial/8250/8250_mtk.c  |  3 ++-
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++++------
 drivers/tty/serial/8250/8250_port.c |  4 ++++
 5 files changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..b866ecef3988 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -51,6 +51,8 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
 struct old_serial_port {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ec4e69e5104e..cefc1a0fa93f 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -31,14 +31,18 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
+	if (dma->shutting_down)
+		goto out;
+
 	ret = serial8250_tx_dma(p);
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p)
+static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tty_port = &p->port.state->port;
@@ -55,6 +59,11 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
+	/* Only an explicit flush can consume a paused transfer at shutdown. */
+	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
+	    !(flush && dma_status == DMA_PAUSED))
+		return;
+
 	count = dma->rx_size - state.residue;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
@@ -73,13 +82,10 @@ static void dma_rx_complete(void *param)
 
 	uart_port_lock_irqsave(&p->port, &flags);
 	if (dma->rx_running)
-		__dma_rx_complete(p);
+		__dma_rx_complete(p, false);
 
-	/*
-	 * Cannot be combined with the previous check because __dma_rx_complete()
-	 * changes dma->rx_running.
-	 */
-	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
+	/* Deliver a completed block on suspend, but don't rearm the UART. */
+	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
@@ -96,6 +102,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +194,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -214,7 +223,9 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 		return;
 
 	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p);
+	__dma_rx_complete(p, true);
+	/* A terminated cookie may later report COMPLETE with no valid residue. */
+	dma->rx_running = 0;
 	dmaengine_terminate_async(dma->rxchan);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
@@ -311,6 +322,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..c6809c02383d 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -129,7 +129,8 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	mtk8250_rx_dma(up);
+	if (!dma->shutting_down)
+		mtk8250_rx_dma(up);
 
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 181916d964f9..b9321cc3af61 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
-		omap_8250_rx_dma_flush(up);
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -780,6 +778,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma) {
+			/* Prevent a completion from rearming RX after the flush. */
+			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +966,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1024,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1088,14 +1096,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
+	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(&p->port);
+
+	if (dma->shutting_down) {
+		priv->delayed_restore = 0;
+		return;
+	}
+
 	if (priv->delayed_restore) {
 		priv->delayed_restore = 0;
 		omap8250_restore_regs(p);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
 		int ret;
 
@@ -1122,7 +1135,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 3bb4cbfef3f9..a07d2b87bc0c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2433,6 +2433,10 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma) {
+			up->dma->shutting_down = true;
+			serial8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

-- 
2.53.0


