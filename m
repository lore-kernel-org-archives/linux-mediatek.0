Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5C5606A6A6
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rhePiLgz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhWAT7kn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=; b=rhePiLgzJAg3Bu
	+7jpbctWjaKGZtLLOGkaxE5qO3fk3XPGyCueGjdpTq67Sx5IFnXjuGD06a5oolYzC87l/H6Mmp64M
	r0vTBt/28+U1VUy5sPZd7nZWGiHOsXYKSJZWF9tbVqRLuVLBZYhx52+440N+X8XkzH6sp7qxgXunL
	0PROuze6g9BoDNGtXeRjYp9fFVpjebfeGN3ApEbLNT0BYHGncPXKH6BNW9otdhc0dP+L3ZDUKGN54
	fJylU7dnUsIpEKWeFiy85JIwcBeoVdAG4GDvTt1bzr+XKxLCpbBavpDXo8M7GrpQOpMLCpV/mPeUK
	nD4GZQDqGTXZObVfuQsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuN-0000000Cdd7-0T4x;
	Wed, 16 Dec 2026 05:50:35 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuA-0000000CdUo-3tWG
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:26 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-4f5baa543baso1039454fac.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400221; x=1798005021; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=XhWAT7knaQ+V08LXlORN18ovxC2ZaGNzpCxEwhPn3UYJm5D5DvdbmBtVpumObjMPn1
         +GYnCmISkohOzMEgvgmugqXJTW55C8AgUR/jJNl0//Lb8vuID5p4oCrJH2qYy+1jJQwT
         WsFAGCAn9BariE9eqf1kMaiprORrBw+LLi7aE8HYqcCl0aAQi6ficnLNnPcq6s9HZo3b
         59OQ5OCgHuIvOf970FcpoY4NB9PNE+S6yvgqpgOp5V1jKxP7jIouMukl+lCvGEPkcFrU
         TxUQ5yydlp5X9Ow7axtBTbR9DJCfJWo01M8L8eesdfAiIT01k59jdCsqaxKdiweVnJ8d
         mwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400221; x=1798005021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=KVDoRzngbGVWd3kVVBf3VhdKyMRrkmtxdWW63/dmYJ2rxwUMkR8VDYgmWk+QOJik4v
         SXcEp5545r6RLOkgjnboiOc6UC0cahqxyb634ZIKXVpr8XlqxvZ848Czy2c/3AdgZcq4
         hSn80Y73n90M8Y0BZxW+OG8TdnY0dr3kOH+NNiliStrAp2e8e+nWFm4kHN4DCVSwYxQA
         W1Xe1x3+0dQgP4l9D1duuNNP/3udpIaNkYBO2ICJprnghhDWltvDCmef1oNcKyxOkv5i
         M5s0hjHmbL7x1H3LJh3oHZo4d61pvTbnj+8hta6kVOLkCT4QEZdzD5YPHv6MLaypnD6R
         A8SA==
X-Forwarded-Encrypted: i=1; AL+hErH2wkwVtsow/15SOXAriwAHCIfKMnW2FHXm3WgZsOXRgevomUgQ++PWc0PAm/yPUjA6wRvB+8r/o7h88gcCbQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFG5/qHXxixWFYBH4ZB/nbaMSeohsyZdv9iSm9IaDKWysPZEn4Q
	fwJWuQgDkjitZ8oXlVBnQFXa448ngYIlq29n2s/YWHrmp//o91oP5dmH
X-Gm-Gg: AZFdTZdz5QTVE59WwWwen5wyh3fZQDsdMHUtuWK6cbVa3gZwW0GyM5Qt0tb75y08iLt
	xTOrPehT1v/o15G8ag3h+Pw9kuerSHbUnOMvKwSajTozvVxG3mEPOI8BICOshXsIMZuzSqReOaJ
	mKMCd24KAJO8rIyy3gxqT9m4X1jpSR+S+Em8bNSNdjSxxFFKVPc3vezVnZswK7/OEhanRCNdA6B
	LHmLpNeBdvl1jwmN8sdZSSlhjlVmk76oKTw8U9z/x4XQ05Ncqcz1ZrRmqz6Ee/U2M4splTfo2iJ
	uJp0APBNv2BLzINi3ugIvUeozxyOz7QKGWUcn0MBcH0s2qNFlcjkv+NHAA6eRw7YWqWPkwC/Gj2
	l3ntjuaNVz6RfNjbegnITN/mu8XI3Lmy0HZYHdcRxGa/79mEGiysEkhCcJLVxWceKjjmPoyiJmS
	sGarl6nk5KU3zDhJGtvyqafg3dZxke7ok8d/e3O/+a1KEwz0gNq5kYga19CvF5iWY8vMSuyRnjS
	AK0qJOFgAOvZ2m/ugqcHUTsdcJQEQyOOVAlytoSQRlzv0dk0e7IaeZreUYanBpYAk3mRKWSz200
	+k9KKjB8Sn3loUwWIYhGj/d9NRX47EQHUtTvPCXOHO0nS6jGRAzPwjd/h5kBadaxFV9Y51Cgufj
	fdtaXBlwGRJ3a45Hq4aOnsmNkavfYJvdHG451pq0EjKzvB99Fq0AKQfY17N/GIJTuCUbICrha6R
	10zm1DMrVSNKBLnx+jcs/rBrIuZLUWYiQf49hlX5LVtdTZm1o0ZubpfiyF6pp7Hkd4y/chpV2Jj
	x+iqaLXD0vcVorgvy2nsqZx
X-Received: by 2002:a05:6870:d108:b0:4d3:7a7b:e1ea with SMTP id 586e51a60fabf-508bd494c26mr1909644fac.5.1797400221449;
        Tue, 15 Dec 2026 21:50:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:10 -0700
Subject: [PATCH v17 1/9] serial: 8250: share TX DMA completion with OMAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-1-24b663105f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_215022_975408_243313E2 
X-CRM114-Status: GOOD (  18.63  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index f8378c4b5195..38cd4613752b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -381,6 +381,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0ddcfc17b004..e3e99ea5307b 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
@@ -137,7 +134,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -179,7 +176,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4fefe3e30b95..7a1cbdb58e92 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1113,30 +1113,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (dma->tx_terminating)
-		return;
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1174,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1217,7 +1193,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0


