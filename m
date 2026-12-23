Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38566606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 03:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLr/XK+Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=o2DML6jW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgYtrFzF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jVpkZhlcolbJB8lcEcplPn4tt5TC+DigkUfoLK3LHHI=; b=vLr/XK+ZsY+R5X
	XM/RaGpNERqaqCaoesCIDbEqD/Q3FxKjxlhfuJyEeChwcltUEoYzOXpx4a3Y4Xn4W49EyzHkb1Shr
	MQkmQFYjnUDw4AQZgclvHivcnrdi0DQvHI/CG9ydT2/fV1kX62KlDiyChuwAYrRl5o3TLyqYazIxq
	saJvTWmlT88elEEkl4rN90uDhDa1ljTS2uOI/B/QjCSKkTcRNHqEntA+/PRSrPqIrWmqYYSfDAixl
	ug1T97rGqEA+LEFY0PozD5FTkUxTWIqQz0qLENOgRgc9h/B7ibLeE4ib7hQ8GOL85tRwQBHr9JDPu
	+5dfMXbFxqvbW/Hzxs9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDBY-0000000C9do-3b1t;
	Wed, 23 Dec 2026 03:38:40 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5k-0000000C6SU-1b0q
	for linux-mediatek@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=jVpkZhlcolbJB8lcEcplPn4tt5TC+DigkUfoLK3LHHI=; b=o2DML6jWkju6zVxSyOCD/PGbpd
	ikAQzUc3ZpeWfC5WBfIBcXyK8HFfLQK9mW3wqgCqG2n0fvPkQTykLri0TqNRUjbhsMxOCdKU7LCPd
	fkHpeTQ7ALAyb0pgBw4CwcCSjlmlZqI8cFvmc+Rc3sDVVbPAqW8diS0Cfqn/HYhtDbQw+ExBECa6X
	yqFSDbXf9NSuv8ZhV0BKz3DL82AKqu0yfDn9pcvlyOrfHAPH+VG8XgF0ZN+FOYLotmrZ5O6FlTjMR
	IyQciE3UB7zLZ//wMzv9cS7ni21lKp7cYurpeAgv6BdXcA+fT/9YxQGERV151U+U8twpr5L5xRUFr
	5P5AAKyw==;
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5f-000000073F1-38Mc
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:39 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8668ee26fc7so479545a34.3
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 19:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996753; x=1798601553; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVpkZhlcolbJB8lcEcplPn4tt5TC+DigkUfoLK3LHHI=;
        b=UgYtrFzFN42wMIlET/o+T2OTrmNeDm78evI6l7FpYPbIuofyHanVsyOcRl+6mt1i+z
         om3zpYlafEK/ldLePSloCLaxRMU5HEbzzhbT77KlBZ7djIU+EgvOWeWQvI9bVyY1tykX
         nFjGAxRCSWDOJhsSXiIcfjrFOwF5DpcK42EUdLu1HvnIXQdIDGgKSrdKJnAFpkFrSwFJ
         5XYI9KvZXbbeex79W29nMyHS/QSaVAdnCTuMWzexYwYTvY9J3HwKHai3zFdf6wn8Cc8P
         S9cAM4ZGcoNQ7ABNVGjFsaEUEciy+gF2dLgvc+H6HoyN4Zx89OTnj7hbD1ojnD8fscp7
         lgWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996753; x=1798601553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVpkZhlcolbJB8lcEcplPn4tt5TC+DigkUfoLK3LHHI=;
        b=eu1ptCZtraNeDioBl9iqYWa1XcSyIFMvVKLl7/TS4ymPehCqccTXRKP+e7ny28phGc
         YmnHpW/Qljkby3JVNJtRSK4bpWGFFPKreViqp/7MIahLPkILuXO12LWl4JpNLDZ7PXyB
         qpK9jaw9baphreN8P94eJ+vEyIHXnQItYvgXv6t4xXXRYq3xVJ1E1EvHdqET6dU4jrij
         iEfz1VWRdfWXOeOHoSDvKJIX37HYu/57uu/46mFrokbUZNoSZoLLiQ0a33NbZ9s1t45u
         Q6VQXUBBBRHRfetgo2Wa4FEte2weCIEu3gmg5xHaFvynwEI3VrAy/izNzyc862V45Z8q
         83xA==
X-Forwarded-Encrypted: i=1; AL+hErF3l1OCdNWOGah4Uvu9s/jmbsP9WSjYpzgM3eqpAFlTK9vLY6QuCyOCmQLaLeh7DNEODo9e0rhoDoMpN2zvYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFRPx9tFba+sy3tvdJfPicFoYNT4QEiDu9NgNdrvgP0MR6HqgHv
	LWCn1ewA5lnO3IpyvQbzn1cYYjgrBAbRv67zvrzAJaqzULOU51dJnFBl
X-Gm-Gg: AZFdTZcpGIxxd4a6LR/YZJiY/xQ/rdjxHpI7tD/QR+CttmI5wqxgZq4YDQTzjVhwocC
	3UomyHZ2oMkea7jwZ7GyQ9fh0dGhks3gO+QogwacDFIeymdLXvd5VJnb4hOVeeTXKtbs9PH+jWp
	eaA3o4wZ55moQPM7Wbifvdqk6/zHCbdlC8QiQDRFE5m3SGKibuHOGAGYnxkb3eg/W/vTBnWA1Ki
	4HTs+KFckjm/AdqWIOqp3fkfdIat79J0ZonMH6jjb4f1I0jju3rx6X3xJPL/nJFMBTFEb4xjkv2
	I8y+STjkwqsiG3YeNB4hd4qi2CHnhv4e1Ee4k3vr61O9TRgvV9qHNdjJ9SvuHP5FBAbAtllIRu4
	g1y6sQO4Cvfmqt8uPdAXvYbtnSELee1BQPZWtFmtrNkgTZbFnQ9aQiQnzqxErAftCGaOIn72JJ8
	IiqPBTdjDMk/nJyocmjJnxhWMjjkeGcN/IDhn9US8DgEJ8kdI7eNQv0Bxdx78rFizX9LFHOhw7N
	WX/61hDKghUg9R+VuvJW8faW3n+iQkmEMKrSEKx1Vl1NtRPLUCxTSo3tdxxEqa7VFp3qpAxS8yB
	3QDU/2eJ4tJkP4mSVxha/byxu+2+sMnOvm4QkbHScKlzxUPDwai8eJ51PtoRrVRJyE7AcWhQ46q
	DHOalzKdXYrb6r6O9sfc/VyIcfvyWUDZUMswH8ry634OKyXoYIaw95hy4fM+7YOZksqIiPCUGf/
	zRRSqYwLP2nbL37O4ZwgCVP0auYsCm8ynf2B+nMGY8UVTpxise4j3nAqp6h+lavskQH/+CdPfy+
	5E=
X-Received: by 2002:a05:6830:640d:b0:862:a48e:24df with SMTP id 46e09a7af769-8668400b667mr3433934a34.15.1797996753146;
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:04 -0700
Subject: [PATCH v19 22/26] serial: 8250: centralize RX DMA callback entry
 in 8250_base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-22-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_033235_822077_03C54777 
X-CRM114-Status: GOOD (  22.65  )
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

An RX interrupt during a MediaTek DMA transfer can queue a generic
descriptor and replace the active cookie, causing completion to
account for the wrong bytes. In addition, if termination fails at
shutdown, a variant-local callback can outlive its module.

Submit generic, OMAP and MediaTek RX descriptors through
serial8250_rx_dma_submit(). Keep both DMA callbacks private to
8250_base. For ports with an rx_complete hook, take port.lock and
check shutdown before calling the driver.

Keep MediaTek RX accounting, retry ownership and rearm logic under
port.lock, prevent timeout and line-status interrupts from draining or
resetting a ring-owned FIFO, handle SysRq unlocked and serialize
configuration mode B with the THRE backup timer.

Select PIO before starting the ring when per-byte error status is
requested, sample CREAD on submission, share serial8250_dma_errors()
across generic and OMAP RX DMA and drop MediaTek's console devm_kfree()
of its DMA structure.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  12 +++
 drivers/tty/serial/8250/8250_dma.c  |  36 ++++++-
 drivers/tty/serial/8250/8250_mtk.c  | 198 ++++++++++++++++++++++++++++--------
 drivers/tty/serial/8250/8250_omap.c |  20 ++--
 drivers/tty/serial/8250/8250_port.c |  70 ++++++++++++-
 5 files changed, 277 insertions(+), 59 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index ee60e44a4b55..ac4aafc14317 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -42,6 +42,9 @@ struct uart_8250_dma {
 	void (*finish_rx_dma)(struct uart_8250_port *p);
 	void (*rx_recovered)(struct uart_8250_port *p);
 	void (*rx_retired)(struct uart_8250_port *p);
+	void (*rx_config)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -85,6 +88,8 @@ struct uart_8250_dma {
 	unsigned char		tx_err;
 	/* RX DMA may access the FIFO; independent of callback retirement. */
 	unsigned char		rx_running;
+	/* A private ring retains FIFO ownership between descriptors. */
+	bool			rx_ring;
 	/* Protected by the UART port lock. */
 	enum uart_8250_tx_state	tx_state;
 	bool			tx_paused;
@@ -220,6 +225,9 @@ static inline bool serial8250_rx_dma_recovering(struct uart_8250_port *up)
 		((up->dma->rx_err || up->dma->rx_running) && up->dma->rx_terminating));
 }
 
+void serial8250_ring_status(struct uart_8250_port *up, unsigned int iir, u16 status);
+void serial8250_dma_errors(struct uart_8250_port *up, u16 status);
+
 /* Keep the desired enables in up->ier while RX DMA recovery masks hardware. */
 static inline void serial8250_out_IER(struct uart_8250_port *up, u8 ier)
 {
@@ -229,6 +237,8 @@ static inline void serial8250_out_IER(struct uart_8250_port *up, u8 ier)
 		ier = 0;
 	else if (serial8250_rx_dma_recovering(up))
 		ier &= ~(UART_IER_RDI | UART_IER_RLSI | UART_IER_RTOIE | up->dma->rx_ier_mask);
+	else if (up->dma && up->dma->rx_ring)
+		ier &= ~up->dma->rx_ier_mask;
 	serial_out(up, UART_IER, ier);
 }
 
@@ -540,6 +550,8 @@ bool serial8250_begin_termios(struct uart_8250_port *up, struct ktermios *termio
 			      const struct ktermios *old, bool clock_update);
 void serial8250_end_termios(struct uart_8250_port *up);
 extern int serial8250_tx_dma(struct uart_8250_port *);
+int serial8250_rx_dma_submit(struct uart_8250_dma *dma,
+			     struct dma_async_tx_descriptor *desc);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 			      unsigned int nents, unsigned int count);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 18671e09125e..a4e968ba770d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -274,6 +274,20 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	if (dma->rx_ring && (dma->rx_ier_mask & UART_IER_RLSI))
+		serial8250_ring_status(p, UART_IIR_NO_INT, serial_lsr_in(p));
+	dma->rx_complete(p);
+}
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
@@ -728,10 +742,24 @@ void serial8250_end_termios(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_NS_GPL(serial8250_end_termios, "SERIAL_8250");
 
+int serial8250_rx_dma_submit(struct uart_8250_dma *dma,
+			     struct dma_async_tx_descriptor *desc)
+{
+	dma_async_tx_callback callback = dma_rx_complete;
+
+	if (dma->rx_complete)
+		callback = serial8250_rx_dma_callback;
+	dmaengine_desc_set_callback(desc, callback, NULL, dma->port);
+	dma->rx_cookie = dmaengine_submit(desc);
+	return dma_submit_error(dma->rx_cookie);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_submit);
+
 int serial8250_rx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
+	int				ret;
 
 	if (dma->shutting_down || p->rx_stopped || dma->rx_running ||
 	    serial8250_rx_dma_recovering(p))
@@ -747,13 +775,11 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	serial8250_do_prepare_rx_dma(p);
-	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, p);
-
-	dma->rx_cookie = dmaengine_submit(desc);
-	if (dma_submit_error(dma->rx_cookie)) {
+	ret = serial8250_rx_dma_submit(dma, desc);
+	if (ret) {
 		if (dma->finish_rx_dma)
 			dma->finish_rx_dma(p);
-		return dma->rx_cookie;
+		return ret;
 	}
 
 	dma->rx_running = 1;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 4763679be152..83dc1db1b602 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -65,18 +65,23 @@ enum dma_rx_status {
 	DMA_RX_START = 0,
 	DMA_RX_RUNNING = 1,
 	DMA_RX_SHUTDOWN = 2,
+	DMA_RX_PIO,
 };
 #endif
 
 struct mtk8250_data {
 	struct uart_8250_port	*uport;
 	unsigned int		rx_pos;
+	bool			rx_discard;	/* CREAD at descriptor submission */
 	unsigned int		clk_count;
 	struct clk		*uart_clk;
 	struct clk		*bus_clk;
 	struct uart_8250_dma	*dma;
 #ifdef CONFIG_SERIAL_8250_DMA
 	enum dma_rx_status	rx_status;
+	struct delayed_work	rx_retry;
+	unsigned int		retry_ms;
+	bool			retry_armed;
 #endif
 	int			rx_wakeup_irq;
 };
@@ -89,26 +94,30 @@ enum {
 };
 
 #ifdef CONFIG_SERIAL_8250_DMA
-static void mtk8250_rx_dma(struct uart_8250_port *up);
+static int mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_rx_drain(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
 
-	if (data->rx_status == DMA_RX_SHUTDOWN)
-		return;
+	lockdep_assert_held_once(&up->port.lock);
 
-	uart_port_lock_irqsave(&up->port, &flags);
+	/* APDMA reports the last interrupt's residue even for a live cookie. */
+	if (dma->rx_cookie <= 0 ||
+	    dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
+		return;
 
-	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
-	total = dma->rx_size - state.residue;
+	total = state.residue <= dma->rx_size ? dma->rx_size - state.residue : 0;
+	if (data->rx_discard) {
+		data->rx_pos = (data->rx_pos + total) % dma->rx_size;
+		up->port.icount.rx += total;
+		return;
+	}
 	cnt = total;
 
 	if ((data->rx_pos + cnt) > dma->rx_size)
@@ -125,41 +134,133 @@ static void mtk8250_dma_rx_complete(void *param)
 		data->rx_pos = cnt;
 	}
 
-	up->port.icount.rx += copied;
+	up->port.icount.rx += total;
+	up->port.icount.buf_overrun += total - copied;
 
 	tty_flip_buffer_push(tty_port);
+}
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
+
+	lockdep_assert_held_once(&up->port.lock);
+	if (data->rx_status == DMA_RX_SHUTDOWN)
+		return;
 
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_drain(up);
+	dma->rx_cookie = 0;
+	if (data->rx_status == DMA_RX_RUNNING && !dma->shutting_down)
+		mtk8250_rx_dma(up);
 }
 
-static void mtk8250_rx_dma(struct uart_8250_port *up)
+static int mtk8250_rx_dma(struct uart_8250_port *up)
 {
+	struct mtk8250_data *data = up->port.private_data;
 	struct uart_8250_dma *dma = up->dma;
-	struct dma_async_tx_descriptor	*desc;
+	struct dma_async_tx_descriptor *desc;
+	unsigned int delay;
+	int ret;
+
+	lockdep_assert_held_once(&up->port.lock);
+	if (data->rx_status != DMA_RX_RUNNING || dma->shutting_down || up->rx_stopped)
+		return -EBUSY;
+	if (dma->rx_cookie > 0)
+		goto enable;
+	/* The workqueue clears pending before the worker takes the port lock. */
+	if (data->retry_armed)
+		return -EBUSY;
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!desc) {
-		pr_err("failed to prepare rx slave single\n");
-		return;
+		ret = -EBUSY;
+		goto retry;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
-
-	dma->rx_cookie = dmaengine_submit(desc);
+	ret = serial8250_rx_dma_submit(dma, desc);
+	if (ret)
+		goto retry;
 
+	data->retry_ms = 0;
+	/* A termios change cannot split bytes already owned by this ring. */
+	data->rx_discard = !!(up->port.ignore_status_mask & UART_LSR_DR);
 	dma_async_issue_pending(dma->rxchan);
+enable:
+	if (!dma->rx_ring) {
+		serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_RX |
+			   (dma->tx_pio ? 0 : MTK_UART_DMA_EN_TX));
+		dma->rx_ring = true;
+	}
+	if (dma->rx_ier_mask & UART_IER_RDI) {
+		dma->rx_ier_mask &= ~UART_IER_RDI;
+		serial8250_out_IER(up, up->ier);
+	}
+	return 0;
+
+retry:
+	/* The previous descriptor may have left the channel enabled. */
+	if (dma->rx_ring) {
+		dma->rx_ier_mask |= UART_IER_RDI;
+		serial8250_out_IER(up, up->ier);
+	}
+	/* DMA mode need not produce another RDI to retry submission. */
+	delay = min(1000U, data->retry_ms ? 2 * data->retry_ms : 20U);
+	if (queue_delayed_work(system_freezable_wq, &data->rx_retry, msecs_to_jiffies(delay))) {
+		data->retry_ms = delay;
+		data->retry_armed = true;
+	}
+	return ret;
+}
+
+static void mtk8250_rx_retry(struct work_struct *work)
+{
+	struct mtk8250_data *data = container_of(to_delayed_work(work),
+						 struct mtk8250_data, rx_retry);
+	struct uart_8250_port *up = data->dma->port;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	/* A PIO interval may have canceled this retry and armed a new one. */
+	if (!data->retry_armed || delayed_work_pending(&data->rx_retry))
+		return;
+	data->retry_armed = false;
+	mtk8250_rx_dma(up);
+}
+
+static void mtk8250_rx_config(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+	struct uart_port *port = &up->port;
+	struct mtk8250_data *data = port->private_data;
+
+	lockdep_assert_held_once(&port->lock);
+	if (data->rx_status == DMA_RX_START || data->rx_status == DMA_RX_SHUTDOWN)
+		return;
+
+	/*
+	 * APDMA cannot report a live prefix. Once the ring owns RBR,
+	 * switching to PIO could deliver newer bytes before its callback.
+	 * Select PIO for per-byte status only before the ring starts.
+	 */
+	if (!dma->rx_ring && ((port->ignore_status_mask & UART_LSR_DR) ||
+	    (port->read_status_mask & (UART_LSR_BI | UART_LSR_FE | UART_LSR_PE)))) {
+		data->rx_status = DMA_RX_PIO;
+		cancel_delayed_work(&data->rx_retry);
+		data->retry_armed = false;
+		data->retry_ms = 0;
+		return;
+	}
+
+	data->rx_status = DMA_RX_RUNNING;
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_dma_enable(struct uart_8250_port *up)
 {
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
-	int lcr = serial_in(up, UART_LCR);
 
 	if (data->rx_status != DMA_RX_START)
 		return;
@@ -170,23 +271,29 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 	dma->txconf.dst_port_window_size	= UART_XMIT_SIZE;
 	dma->txconf.dst_addr				= dma->tx_addr;
 
-	serial_out(up, UART_FCR, UART_FCR_ENABLE_FIFO | UART_FCR_CLEAR_RCVR |
-		UART_FCR_CLEAR_XMIT);
-	serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_RX |
-		   (dma->tx_pio ? 0 : MTK_UART_DMA_EN_TX));
+	/* Exclude the THRE backup timer while DLAB aliases IER. */
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		int lcr = serial_in(up, UART_LCR);
 
-	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
-	serial_out(up, MTK_UART_EFR, UART_EFR_ECB);
-	serial_out(up, UART_LCR, lcr);
+		serial_out(up, UART_FCR, UART_FCR_ENABLE_FIFO | UART_FCR_CLEAR_RCVR |
+			   UART_FCR_CLEAR_XMIT);
+		serial_out(up, MTK_UART_DMA_EN, dma->tx_pio ? 0 : MTK_UART_DMA_EN_TX);
+		serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
+		serial_out(up, MTK_UART_EFR, UART_EFR_ECB);
+		serial_out(up, UART_LCR, lcr);
+	}
 
 	if (dmaengine_slave_config(dma->rxchan, &dma->rxconf) != 0)
 		pr_err("failed to configure rx dma channel\n");
 	if (dmaengine_slave_config(dma->txchan, &dma->txconf) != 0)
 		pr_err("failed to configure tx dma channel\n");
 
-	data->rx_status = DMA_RX_RUNNING;
+	guard(uart_port_lock_irqsave)(&up->port);
+	dma->rx_cookie = 0;
+	data->rx_status = DMA_RX_PIO;
 	data->rx_pos = 0;
-	mtk8250_rx_dma(up);
+	data->retry_armed = false;
+	data->retry_ms = 0;
 }
 #endif
 
@@ -201,6 +308,8 @@ static int mtk8250_startup(struct uart_port *port)
 		up->dma = NULL;
 
 	if (up->dma) {
+		up->dma->rx_ring = false;
+		up->dma->rx_ier_mask = 0;
 		data->rx_status = DMA_RX_START;
 		kfifo_reset(&port->state->port.xmit_fifo);
 	}
@@ -217,8 +326,13 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
-		data->rx_status = DMA_RX_SHUTDOWN;
+	if (up->dma) {
+		scoped_guard(uart_port_lock_irqsave, port) {
+			data->rx_status = DMA_RX_SHUTDOWN;
+			serial_out(up, MTK_UART_DMA_EN, up->dma->tx_pio ? 0 : MTK_UART_DMA_EN_TX);
+		}
+		cancel_delayed_work_sync(&data->rx_retry);
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -232,7 +346,8 @@ static void mtk8250_disable_intrs(struct uart_8250_port *up, int mask)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&up->port.lock);
 
-	serial_out(up, UART_IER, serial_in(up, UART_IER) & (~mask));
+	up->ier &= ~mask;
+	serial8250_out_IER(up, up->ier);
 }
 
 static void mtk8250_enable_intrs(struct uart_8250_port *up, int mask)
@@ -240,7 +355,8 @@ static void mtk8250_enable_intrs(struct uart_8250_port *up, int mask)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&up->port.lock);
 
-	serial_out(up, UART_IER, serial_in(up, UART_IER) | mask);
+	up->ier |= mask;
+	serial8250_out_IER(up, up->ier);
 }
 
 static void mtk8250_set_flow_ctrl(struct uart_8250_port *up, int mode)
@@ -321,14 +437,8 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	int mode;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma) {
-		if (uart_console(port)) {
-			devm_kfree(up->port.dev, up->dma);
-			up->dma = NULL;
-		} else {
-			mtk8250_dma_enable(up);
-		}
-	}
+	if (up->dma && !uart_console(port))
+		mtk8250_dma_enable(up);
 #endif
 
 	/*
@@ -510,6 +620,10 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 		data->dma->fn = mtk8250_dma_filter;
 		/* APDMA reads the dedicated TX window, not the divisor latch. */
 		data->dma->live_termios = true;
+		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
+		data->dma->rx_dma = mtk8250_rx_dma;
+		data->dma->rx_config = mtk8250_rx_config;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 54debccfe786..ce520c81ff47 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1226,16 +1226,14 @@ static int omap_8250_rx_dma_checkpoint(struct uart_8250_port *p)
 	return 0;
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
 	if (dma->rx_pause_pending) {
 		/* The flush worker owns the copy after a pause race. */
@@ -1326,6 +1324,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma            *dma = p->dma;
 	struct dma_async_tx_descriptor  *desc;
 	u32				reg;
+	int				ret;
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
@@ -1357,11 +1356,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
-
-	dma->rx_cookie = dmaengine_submit(desc);
-	if (dma_submit_error(dma->rx_cookie))
-		return dma->rx_cookie;
+	ret = serial8250_rx_dma_submit(dma, desc);
+	if (ret)
+		return ret;
 	priv->rx_copied = 0;
 	dma->rx_running = 1;
 
@@ -1516,6 +1513,8 @@ static u16 omap_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir, u16 status
 				status = serial_lsr_in(up) | (status & UART_LSR_BRK_ERROR_BITS);
 			if (status & (UART_LSR_DR | UART_LSR_BI))
 				status = serial8250_rx_chars(up, status);
+			else if (status & UART_LSR_BRK_ERROR_BITS)
+				serial8250_dma_errors(up, status);
 			omap_8250_rx_dma(up);
 		}
 	}
@@ -1872,6 +1871,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->rx_recovered = omap_8250_rx_recovered;
 		if (!(priv->habit & UART_HAS_EFR2))
 			dma->rx_retired = omap_8250_rx_retired;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5f8ee638369e..fae0a22e652c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1928,11 +1928,61 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir, u16 *stat
 
 		/* DMA may have consumed the last byte since the IRQ's LSR read. */
 		*status = serial_lsr_in(up);
+		if (!(*status & (UART_LSR_DR | UART_LSR_BI)) &&
+		    (*status & UART_LSR_BRK_ERROR_BITS))
+			serial8250_dma_errors(up, *status);
 		return *status & (UART_LSR_DR | UART_LSR_BI);
 	}
 	return up->dma->rx_dma(up);
 }
 
+void serial8250_dma_errors(struct uart_8250_port *up, u16 status)
+{
+	struct uart_port *port = &up->port;
+	struct tty_port *tport = &port->state->port;
+
+	/* DMA consumed the byte. Never attach its errors to later PIO input. */
+	up->lsr_saved_flags &= ~UART_LSR_BRK_ERROR_BITS;
+	if (status & UART_LSR_BI) {
+		port->icount.brk++;
+		uart_handle_break(port);
+	} else if (status & UART_LSR_PE) {
+		port->icount.parity++;
+	} else if (status & UART_LSR_FE) {
+		port->icount.frame++;
+	}
+	if (status & UART_LSR_OE) {
+		port->icount.overrun++;
+		if (port->read_status_mask & ~port->ignore_status_mask & UART_LSR_OE) {
+			if (!tty_insert_flip_char(tport, 0, TTY_OVERRUN))
+				port->icount.buf_overrun++;
+			tty_flip_buffer_push(tport);
+		}
+	}
+}
+EXPORT_SYMBOL_GPL(serial8250_dma_errors);
+
+void serial8250_ring_status(struct uart_8250_port *up, unsigned int iir, u16 status)
+{
+	u8 mask = up->dma->rx_ier_mask;
+
+	serial8250_dma_errors(up, status);
+
+	/* An empty APDMA completion can repeat the previous residue. */
+	if (!(status & UART_LSR_FIFOE))
+		mask &= ~UART_IER_RLSI;
+	else if (!(status & UART_LSR_DR))
+		mask |= UART_IER_RLSI;
+
+	/* The callback may not be able to rearm until this IRQ returns. */
+	if ((iir & 0x3f) == UART_IIR_RDI || (iir & 0x3f) == UART_IIR_RX_TIMEOUT)
+		mask |= UART_IER_RDI;
+	if (mask != up->dma->rx_ier_mask) {
+		up->dma->rx_ier_mask = mask;
+		serial8250_out_IER(up, up->ier);
+	}
+}
+
 /*
  * Context: port's lock must be held by the caller. The caller must
  * release it via guard(uart_port_lock_check_sysrq_irqsave) or
@@ -1944,6 +1994,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct tty_port *tport = &port->state->port;
 	bool skip_rx = false;
+	bool ring_active;
 	u16 status;
 
 	lockdep_assert_held_once(&port->lock);
@@ -1953,11 +2004,16 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 
 	status = serial_lsr_in(up);
 
+	/* A private ring owns the FIFO, but RX still signals a wakeup. */
+	ring_active = up->dma && up->dma->rx_ring;
+	if (ring_active)
+		serial8250_ring_status(up, iir, status);
+
 	/*
 	 * Recover from no-data-ready and FIFO error condition to avoid getting
 	 * stuck in the ISR.
 	 */
-	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
+	if (!ring_active && !(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
 		serial8250_clear_rx_fifo(up);
 
 	if (serial8250_rx_dma_recovering(up))
@@ -1993,7 +2049,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 				tty_kref_put(tty);
 			}
 		}
-		if (!up->dma || handle_rx_dma(up, iir, &status))
+		if (!ring_active && (!up->dma || handle_rx_dma(up, iir, &status)))
 			status = serial8250_rx_chars(up, status);
 	}
 	serial8250_modem_status(up);
@@ -3038,6 +3094,13 @@ static void serial8250_set_afe(struct uart_port *port, struct ktermios *termios)
 
 static void serial8250_set_errors_and_ignores(struct uart_port *port, struct ktermios *termios)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+
+	if (up->dma && up->dma->rx_ring) {
+		if (up->lsr_saved_flags & UART_LSR_BRK_ERROR_BITS)
+			serial8250_dma_errors(up, up->lsr_saved_flags);
+	}
+
 	/*
 	 * Specify which conditions may be considered for error handling and the ignoring of
 	 * characters. The actual ignoring of characters only occurs if the bit is set in
@@ -3162,6 +3225,9 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 		serial8250_set_efr(port, termios);
 		serial8250_set_divisor(port, baud, quot, frac);
 		serial8250_set_fcr(port, termios);
+		/* Publish the RX owner and the new line-status masks together. */
+		if (up->dma && up->dma->rx_config)
+			up->dma->rx_config(up);
 		/* Consoles manually poll CTS for hardware flow control. */
 		if (uart_console(port) &&
 		    !(port->rs485.flags & SER_RS485_ENABLED)

-- 
2.53.0


