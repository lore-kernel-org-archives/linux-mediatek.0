Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC87606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 04:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y30WKK1u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e/BdmopE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkH6CK0D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O2Us9/NFuX2BUBpuD+lgu/Cpb33G8nfVZbmzGDye7L0=; b=y30WKK1uR/rrmg
	13dpAWXLGN4ac3stEz2QY5igef6AkWj0YouCTsXQ21lRnoNQyhbbehCBuEDcTrEQKEePw8sxVCGlt
	9tbNAoD/C38DIbBTSGQ230TOfKUDRBarqB3nDIeowe3oWx5W8nHxjfgRmFjmjT0Ehz4ZSAWHs7wHu
	G4T9svkGdVSDmidEVZdhAiNlKpqK3VCE1Dk3kpmY2PuST+docDC6zTbNFY1G4Jy9PuwvFGJlRwCdm
	43gXpQO0jhSWIVQp0kpZoqp7fuDK1NLmUnKa/l6wb0Vx/ttyPxK2ORp14Q0r0JZCFePszUMrJuwtt
	prylj+KpYuE9+vXWRxAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemBH-0000000427V-2UAP;
	Sat, 19 Dec 2026 04:36:30 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8P-000000041Pa-1iP8
	for linux-mediatek@bombadil.infradead.org;
	Sat, 19 Dec 2026 04:33:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=O2Us9/NFuX2BUBpuD+lgu/Cpb33G8nfVZbmzGDye7L0=; b=e/BdmopEKRJA4QgrVvNwIC7VCF
	k5caCjAgPPwoklDIxJfpSUwAjEl3DMFMVR97wFIGDbAsbEB5f8CzO6/MdhTWZ6srRu2Ft58xOU2Qt
	08XWPF5jVbuTXf/NQ7x+a0CIvZZcz5nP0Tn2cVwTDMZuU6Lqcw0bbrqDSip2IecsLnzKoEuzeJ1vU
	yx2TEcLmOg0Svs7bJJwDxn1+X+cgp7q3E+/JyMGGDMShsPh4N282l/W3V6uQEzHIJ8ZWjJFs0l82F
	cCSkAVmp3HkWTV31C/y4PoaLPj5UgQExu8w8vmSgILzGDhvZcOjsx9qhmqNX4B223iWMystwKqHz8
	r04opNNQ==;
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8M-00000009EjU-25KK
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 04:33:28 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1594710eaf.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 20:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654804; x=1798259604; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2Us9/NFuX2BUBpuD+lgu/Cpb33G8nfVZbmzGDye7L0=;
        b=vkH6CK0Db++WAkBm6zKfM9vKQr6qzDO86TujvN+Xm8+ZJ5AluNTiKHyDsvLH+lqfNp
         GThnmWE/gLqbpu4lbnz/Jiicix+JhaSqA7ZIa7sXIJds3WG6CFZ0Qf3F/mN5p3Vndyvw
         3H/LQnhXSiqBYs18SCXA2eE6nFfm+uCB4k4vWC0Z0mB02og4RLA/6NdWsUZRFqAdUgfi
         J9soXGGwsahwBY13UTGzUgu8jQwcrSwjgF3COsZxeEpOlih3fcE+zwX8DH7TVvV3wd/5
         2lTgAvKMqrqC5U6fN5AtIh2KSrjuTpsrFYo4Tr7tDSX3HSeUL7d0tasqDl1TqfMT/kTm
         BTVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654804; x=1798259604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O2Us9/NFuX2BUBpuD+lgu/Cpb33G8nfVZbmzGDye7L0=;
        b=TtuG9gt6/pWjil9/M9xj1UeQoMOrKiNsnod8J1J5zm/V1c/gxGMaYnbOx1dy/qU91L
         cZX1bm8pVJFptEHHeIpYRYT7fQrb7vi0PS3s83Wtojh+OrQfdFIXfgsTUrbJTpebzdsp
         D6jXbwf7ohP149K+QRQVUXhRiX8a0jWlPUejgevdzKQaj0xyMt1GsgY8stp4P63+dQdB
         sOzU78hyNsjouY+EGd4z3iH0A6mVpiHo7ZL5GEvWpAaLjBSeFXOQxauRiTjG+Dd8ygQU
         jqGiPf0jF9WTJs5DfvmECJqkXFEJyhWMKcYtcssMRMHlebL5ZC+rhh0892QdNdlqR4NA
         5P3g==
X-Forwarded-Encrypted: i=1; AL+hErEeH3XKp6rkTW0cnijVhDwfJB2tk0CRyL8nWrr4zE3GfLRXuj1b5rfiJl3A87U7RoxGHD7UPEgtW7xANs1cDQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGLwAaApOW2MJ424+qZt5dh+i8Q8UfmtQtoFP4mmRNC8UNC0FPR
	HxFwSOzsFqfovTWUShSLoWndGBfvzQMQW5jwmkmDMWEdewNfBDkMhoNT
X-Gm-Gg: AZFdTZehKKHyQHuxApyvXZ0q2//5MTqdNpCcesocFk7r6aJ2jmCqiJYZjIMtqzITt2E
	HRXi2UCOPKWgbnBROVMNsClcxCuRM8ESGOeg4oLcuB4rzrO7RyBIqNv8qf1ahvCGDIFO3PCtrir
	2ulgdnolFzImjiOL4EjOnUrOQxLEa4BRAKd8w7HoJMTPwT7UK5pxdhU5lN6r1XQJJMEmhU438Gw
	k9FkRx0TNVsqQSyBrL5TqCxh6t8cm5XIFnTtPUH/AXwhAXh2i1iN1GUm6w79GC5H9tu6m0awgIG
	EbX2kmFlqDUndzozgNwqpDvyWu+lKejgE5dTk+9ZChUTCMmOcnQ8wLFm/xEuGtGjrG+mCd/WoFE
	s2ga/eHNJ7OLZ5NeMJWI+IAx42aVDkg3sd26U38k3588Ow9EEmue0YjdT2k6qVuKNHtydSLwF9o
	Xcb7UTp0A+DCnbFRskzYNNA3BshlEWKviET4TsEew5GHJGL7lg4jOYMT0o+V1BgJTSWcfZfWIHV
	U4Okl74UlUdJn1u00zKjqx3fLePadriOD2qoTZSznZpGhr4DJ86J0bwJ07SP0YxrmR/ppUXcDKu
	0R+FckiPXk1sw3mCxCFETtFrzU8X812XARKLON7i4hXqb0YHH4m5XLN+Bz3WbxlT/49DmEkfx8v
	jVmMugubTL8qedRdg0pcc7mQsDVKJijfyewgIc1QR8BOQKL2ZQZF3PDGeuMgqYWOHInCHx9f+/T
	HDBuTqSBKtmRDFSDFnepPBGIBsJj1eSqQrHSDka3hzSTjA9pSBdXdprKdoJA5avPnn1+NkfkDwH
	5z8
X-Received: by 2002:a05:6820:1999:b0:71e:a4:3257 with SMTP id 006d021491bc7-72ecc848d79mr335990eaf.56.1797654804233;
        Fri, 18 Dec 2026 20:33:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:59 -0700
Subject: [PATCH v18 09/15] serial: 8250_omap: serialize RX DMA completion
 and flushing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-9-02f62c3f636f@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_043326_654826_3C11EFF5 
X-CRM114-Status: GOOD (  26.72  )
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

When runtime suspend flushes RX concurrently with the DMA callback,
both can account the same transfer and insert its bytes into the flip
buffer. The callback holds the port lock, while runtime suspend relies
on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and queue a delayed autosuspend attempt.
With a zero delay, returning -EBUSY alone does not schedule a retry.
Request autosuspend without advancing last_busy, so retrying does not
restart the entire idle delay. Cancel a pending retry on successful
suspend or resume and drain the work before unregistering the port.

Keep the bounded reset poll under the lock so the IRQ handler cannot
rearm RX while reset is in progress. Log a timeout after unlocking.
Ignore callbacks for transfers already consumed by a flush. Do not
restart the receiver while throttled or transmitting half duplex.
Apply the same check on timeout, unthrottle and RS-485 turnaround.
Restore the receive interrupts if suspend consumed the transfer
whose callback would have enabled them. Recheck throttle state at
startup: hangup can clear the tty flag without calling unthrottle.
Only mask RX for the configured flow-control modes. Once throttled,
request unthrottle even if the mode changes. Allow RX recovery as
soon as startup enables the receiver, independently of TX readiness.
Keep a permanent RX stop separate from temporary masking for throttle,
overrun backoff or half-duplex TX. Drain the backoff work on shutdown.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_bcm2835aux.c |   4 +-
 drivers/tty/serial/8250/8250_core.c       |  28 ++++--
 drivers/tty/serial/8250/8250_fsl.c        |   2 +-
 drivers/tty/serial/8250/8250_mxpcie.c     |   2 +-
 drivers/tty/serial/8250/8250_omap.c       | 155 ++++++++++++++++++++----------
 drivers/tty/serial/8250/8250_port.c       |  11 ++-
 include/linux/serial_8250.h               |   1 +
 7 files changed, 133 insertions(+), 70 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 74c5c521c567..45e3e3782491 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -113,7 +113,7 @@ static void bcm2835aux_set_autoflow(struct uart_port *port, tcflag_t cflag,
 		/* Restore the throttle state lost in startup/resume/rs485 paths */
 		if (bcm2835aux_tty_throttled(port)) {
 			/* let the FIFO fill up and de-assert RTS in hardware */
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up_to_u8250p(port));
 			/* reclaim an RTS lowered by software flow control */
 			if ((cflag & CBAUD) != B0)
 				port->mctrl |= TIOCM_RTS;
@@ -162,7 +162,7 @@ static void bcm2835aux_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void bcm2835aux_unthrottle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2f01b34974a7..da816468d0d6 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -753,6 +753,12 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 						 overrun_backoff);
 
 	guard(uart_port_lock_irqsave)(&up->port);
+	if ((up->port.flags & UPF_DEAD) || !up->port.state ||
+	    up->rx_stopped || up->rx_throttled ||
+	    (up->dma && up->dma->shutting_down) ||
+	    (up->em485 && !up->em485->tx_stopped &&
+	     !(up->port.rs485.flags & SER_RS485_RX_DURING_TX)))
+		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	serial_out(up, UART_IER, up->ier);
 }
@@ -787,6 +793,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->tx_loadsz		= up->tx_loadsz;
 	uart->capabilities	= up->capabilities;
 	uart->port.throttle	= up->port.throttle;
+	uart->rx_throttled	= false;
+	uart->rx_stopped	= true;
 	uart->port.unthrottle	= up->port.unthrottle;
 	uart->port.rs485_config	= up->port.rs485_config;
 	uart->port.rs485_supported = up->port.rs485_supported;
@@ -866,6 +874,16 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (up->dl_write)
 		uart->dl_write = up->dl_write;
 
+	/* Initialise interrupt backoff work if required */
+	if (up->overrun_backoff_time_ms > 0) {
+		uart->overrun_backoff_time_ms =
+			up->overrun_backoff_time_ms;
+		INIT_DELAYED_WORK(&uart->overrun_backoff,
+				serial_8250_overrun_backoff_work);
+	} else {
+		uart->overrun_backoff_time_ms = 0;
+	}
+
 	/* Check the type (again)! It might have changed by the port.type assignment above. */
 	if (uart->port.type != PORT_8250_CIR) {
 		if (uart_console_registered(&uart->port))
@@ -891,16 +909,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (!uart->lsr_save_mask)
 		uart->lsr_save_mask = LSR_SAVE_FLAGS;	/* Use default LSR mask */
 
-	/* Initialise interrupt backoff work if required */
-	if (up->overrun_backoff_time_ms > 0) {
-		uart->overrun_backoff_time_ms =
-			up->overrun_backoff_time_ms;
-		INIT_DELAYED_WORK(&uart->overrun_backoff,
-				serial_8250_overrun_backoff_work);
-	} else {
-		uart->overrun_backoff_time_ms = 0;
-	}
-
 	return 0;
 }
 
diff --git a/drivers/tty/serial/8250/8250_fsl.c b/drivers/tty/serial/8250/8250_fsl.c
index 3578d70594ed..b2c261b7941f 100644
--- a/drivers/tty/serial/8250/8250_fsl.c
+++ b/drivers/tty/serial/8250/8250_fsl.c
@@ -74,7 +74,7 @@ int fsl8250_handle_irq(struct uart_port *port)
 
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3b2c3e7b034e..52e4b6b74078 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -319,7 +319,7 @@ static void mxpcie8250_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void mxpcie8250_unthrottle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 3039773b1b30..dbbba5af69f8 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -146,10 +146,9 @@ struct omap8250_priv {
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
-	bool throttled;
 
 	struct pinctrl *pinctrl;
 	struct pinctrl_state *pinctrl_wakeup;
@@ -630,6 +629,15 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	/* Retrying a contended suspend is not new device activity. */
+	__pm_runtime_suspend(priv->uport->port.dev, RPM_AUTO);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
@@ -694,7 +702,8 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 		uart_port_lock(port);
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+			serial_out(up, UART_IER, up->ier);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
@@ -713,11 +722,30 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 	return IRQ_RETVAL(ret);
 }
 
+static bool omap_8250_rx_blocked(struct uart_8250_port *p)
+{
+	return p->rx_throttled || p->rx_stopped ||
+	       (p->dma && p->dma->shutting_down) ||
+	       (p->em485 && !p->em485->tx_stopped &&
+		!(p->port.rs485.flags & SER_RS485_RX_DURING_TX));
+}
+
+static void omap_8250_enable_rx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+	if (omap_8250_rx_blocked(up))
+		return;
+
+	up->ier |= UART_IER_RLSI | UART_IER_RDI;
+	serial_out(up, UART_IER, up->ier);
+}
+
 static int omap_8250_startup(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
+	struct tty_struct *tty;
 	int ret;
 
 	/* ISR and runtime PM need the uport; probe sets it only after registration */
@@ -749,11 +777,21 @@ static int omap_8250_startup(struct uart_port *port)
 		up->dma = NULL;
 	}
 
-	/* Synchronize UART_IER access against the console. */
+	/* Hangup can clear TTY_THROTTLED without calling unthrottle(). */
+	tty = tty_port_tty_get(&port->state->port);
 	scoped_guard(uart_port_lock_irq, port) {
-		up->ier = UART_IER_RLSI | UART_IER_RDI;
+		up->rx_stopped = false;
+		up->rx_throttled = tty && tty_throttled(tty) &&
+			((C_CRTSCTS(tty) && (port->status & UPSTAT_AUTORTS)) ||
+			 (I_IXOFF(tty) && (port->status & UPSTAT_AUTOXOFF)));
+		if (up->rx_throttled)
+			port->status |= UPSTAT_SYNC_FIFO;
+		else
+			port->status &= ~UPSTAT_SYNC_FIFO;
+		up->ier = omap_8250_rx_blocked(up) ? 0 : UART_IER_RLSI | UART_IER_RDI;
 		serial_out(up, UART_IER, up->ier);
 	}
+	tty_kref_put(tty);
 
 	/* Enable module level wake up */
 	priv->wer = OMAP_UART_WER_MOD_WKUP;
@@ -797,6 +835,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 				up->dma->rx_running = 0;
 		}
 		up->ier = 0;
+		port->status &= ~UPSTAT_SYNC_FIFO;
 		serial_out(up, UART_IER, 0);
 	}
 
@@ -821,29 +860,34 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 static void omap_8250_throttle(struct uart_port *port)
 {
-	struct omap8250_priv *priv = port->private_data;
+	struct uart_8250_port *up = up_to_u8250p(port);
 
-	guard(serial8250_rpm)(up_to_u8250p(port));
+	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
-	priv->throttled = true;
+	/* Pair unthrottle even if the flow control mode changes meanwhile. */
+	port->status |= UPSTAT_SYNC_FIFO;
+	up->rx_throttled = true;
+	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+	serial_out(up, UART_IER, up->ier);
 }
 
 static void omap_8250_unthrottle(struct uart_port *port)
 {
-	struct omap8250_priv *priv = port->private_data;
 	struct uart_8250_port *up = up_to_u8250p(port);
 
 	guard(serial8250_rpm)(up);
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(port);
 
-	priv->throttled = false;
+	port->status &= ~UPSTAT_SYNC_FIFO;
+	up->rx_throttled = false;
+	if (omap_8250_rx_blocked(up))
+		return;
+	/* rx_dma() may mask RX again to wait for a pending completion. */
+	omap_8250_enable_rx(up);
 	if (up->dma)
 		up->dma->rx_dma(up);
-	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
 }
 
 static int omap8250_rs485_config(struct uart_port *port,
@@ -931,7 +975,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -944,6 +987,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -999,7 +1044,7 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
+	if (dma->shutting_down || !dma->rx_running)
 		return;
 
 	/*
@@ -1011,11 +1056,7 @@ static void __dma_rx_complete(void *param)
 		return;
 
 	__dma_rx_do_complete(p);
-	if (priv->throttled)
-		return;
-
-	p->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(p, UART_IER, p->ier);
+	omap_8250_enable_rx(p);
 	if (!(priv->habit & UART_HAS_EFR2))
 		omap_8250_rx_dma(p);
 }
@@ -1025,15 +1066,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1042,29 +1080,26 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!(priv->habit & UART_HAS_EFR2))
+		omap_8250_enable_rx(p);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
-	if (dma->shutting_down)
+	if (omap_8250_rx_blocked(p))
 		return 0;
 
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1077,16 +1112,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
@@ -1105,9 +1138,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1288,8 +1319,7 @@ static void am654_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir,
 		omap_8250_rx_dma_flush(up);
 		serial_in(up, UART_IIR);
 		serial_out(up, UART_OMAP_EFR2, 0x0);
-		up->ier |= UART_IER_RLSI | UART_IER_RDI;
-		serial_out(up, UART_IER, up->ier);
+		omap_8250_enable_rx(up);
 	} else {
 		am654_8250_handle_uart_errors(up, iir, status);
 	}
@@ -1525,8 +1555,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1618,6 +1647,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1631,6 +1661,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1772,25 +1803,30 @@ static int omap8250_soft_reset(struct device *dev)
 		syss = uart_read(priv, UART_OMAP_SYSS);
 	} while (--timeout && !(syss & OMAP_UART_SYSS_RESETDONE));
 
-	if (!timeout) {
-		dev_err(dev, "timed out waiting for reset done\n");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return timeout ? 0 : -ETIMEDOUT;
 }
 
 static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev))
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
+		return -EBUSY;
+	}
 
+	/* RX completion must not rearm the channel between reset and flush. */
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1800,9 +1836,20 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx && up->dma->rx_running) {
 		omap_8250_rx_dma_flush(up);
+		/* The flush consumed the completion that would unmask RX. */
+		omap_8250_enable_rx(up);
+	}
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret) {
+		dev_err(dev, "timed out waiting for reset done\n");
+		return ret;
+	}
 
+	cancel_delayed_work(&priv->suspend_retry_work);
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);
 	atomic_set(&priv->active, 0);
@@ -1815,6 +1862,8 @@ static int omap8250_runtime_resume(struct device *dev)
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
 
+	cancel_delayed_work(&priv->suspend_retry_work);
+
 	/* Did the hardware wake to a device IO interrupt before a wakeirq? */
 	if (atomic_read(&priv->active))
 		return 0;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 6c16a7854907..40b831fd1d0c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1311,7 +1311,7 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 	serial8250_out_MCR(p, mcr);
 
 	/* Idle reconfiguration sets RTS only; no TX disabled the receiver. */
-	if (toggle_ier && p->em485->tx_stopped)
+	if (toggle_ier && (!p->em485 || p->em485->tx_stopped))
 		return;
 
 	/*
@@ -1333,7 +1333,8 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			 */
 			lockdep_assert_held_once(&p->port.lock);
 
-			p->ier |= UART_IER_RLSI | UART_IER_RDI;
+			if (!p->rx_stopped && !p->rx_throttled)
+				p->ier |= UART_IER_RLSI | UART_IER_RDI;
 			serial_port_out(&p->port, UART_IER, p->ier);
 		}
 	}
@@ -2615,8 +2616,10 @@ static void serial8250_shutdown(struct uart_port *port)
 	struct uart_8250_em485 *em485 = up->em485;
 
 	guard(serial8250_rpm)(up);
-	scoped_guard(uart_port_lock_irqsave, port)
+	scoped_guard(uart_port_lock_irqsave, port) {
+		up->rx_stopped = true;
 		serial8250_quiesce_tx(up);
+	}
 
 	if (em485) {
 		/* tx_shutdown freezes active_timer until the final drain. */
@@ -2628,6 +2631,8 @@ static void serial8250_shutdown(struct uart_port *port)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+	if (up->overrun_backoff_time_ms)
+		cancel_delayed_work_sync(&up->overrun_backoff);
 
 	guard(uart_port_lock_irqsave)(port);
 	serial8250_rpm_put_tx(up);
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index 9c0418436b37..585c39daf01b 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -134,6 +134,7 @@ struct uart_8250_port {
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
 	bool			tx_shutdown;	/* TX stopped across shutdown */
+	bool			rx_throttled;	/* Keep RX off on RS-485 turnaround */
 	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend

-- 
2.53.0


