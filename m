Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD53606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 09:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WCeCgGzE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRHUhXsh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=; b=WCeCgGzEQmu2wolq2Ake1v8psV
	PD3Q+XZO7f7Rzfn4EH2wv+BkR0DXvccpIMZpI4Qhw/oY3bBL9OEvYb9c0EUiaJH8qkd8b90RL85S+
	eHOpLcGd6lofw37R/gb+ws6yuM8jL5GOhupeoEPE3ltIn/3+oA5hP/PjmnzcF3fOh1+GWBBw0Fnbm
	9TaxatE9lwxy7/AkrUsjERKq/1pFx8FnihXgy8YR5wV9xAiUWhwL63I8rR68/GdSq9ZaXJqqDhe19
	viQJA8BCsKjENX7s6ILmsrDW6qZXOpwkuijQH0WTVFdHjsQNCG9TCTKVn8uVgaDD2kxaoxBUoCic/
	g1eK/Vaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPwY-0000000HQKt-1YOl;
	Fri, 04 Dec 2026 09:51:06 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPwO-0000000HQJT-2eDZ
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 09:51:03 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4bd734cf350so475600fac.1
        for <linux-mediatek@lists.infradead.org>; Fri, 04 Dec 2026 01:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377855; x=1796982655; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=FRHUhXsh6BEOHigpWyAVFpxKhl0cUe3D+7IfgtlqpTf3Ozktm1xy+8wC4T34TaCQNa
         gDWmoVQ5eX0RpmGqpE5IAr6zLucesuAPKI+ZDyTZB28v6536a8B7e4cqIwD/W8QhixpX
         qZbgFAWVnaa5y7SJ4Bw/pB45LVGQjfvskL9vqASj8UBqVWQoLZ/PBMet54rQq7pYXQnk
         3uALjbqwlsec5emeM8SA8xO7MTy+v114hS4ZrwhNn/MQxXjZo/O2xB0ixign5QNjQ7Y4
         b36ZBeY5Pd/WQoqfxGrRCg0fZPuPdnCqggn5yRZQaLA2I3azc7f9nM0Uh5oFZUDqWXS1
         lOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377855; x=1796982655;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=NY32CUlojSD4TFVb6eQ6zt2MxoMxnEVfDtjFGEKk82piCl8AJZcoEaTtRKworai15H
         V41vqfwqLow9hG+2MxjelzlHm1E8bZDSaiUoz9kKdNDBK9CGAeHfYR7nvFWEXDT9ce7c
         EBt89//7zv9aCz77JX6U0MTv9PZ+OvcaDY99f/yT9VAAVJYKDwEvNVkiD45MQPwYeG3b
         EEtz+00yTHPl2jS4NVRkFKRgYl+dDSNxgEYI8gKgtPQ9aj9/yP6oM9hpiaP0ZORlTGAP
         YambCDkUlrzxoEyPo1UXVy2ny0Ij0N5NO7FVYcpb8a9UaTeQbGDB1MknJCGDwmcwikGo
         o4KA==
X-Forwarded-Encrypted: i=1; AL+hErEFaU6FrAK2RaBrJwluim0vypKjfJNIORn+OiAvIhyAmpZYmmbyYEp263NuqztUHhr+53A2T+lAyCunEo9k9A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/fNeyMcShd86nN3xe874Zi4etshWDgTF8nrPKKnyWPEs/4e1Xd
	q1EzWWKflvyPVbi7p5+Iw1cE5wYSdcF2DQXvKYnJowIStmPq9MiRbzlC
X-Gm-Gg: AZFdTZdzMJQAj8Ilc9JHaf0ciJcxlW0amgYB4w83WQonZAI0TL/9X1nuHdKr4j98cJ6
	hhk3EcCEMfXxLfXQzMWGiUMzLRoYfSKEdvee84FZn3NQQmIMYXmwtRgqmUuGaPmky3h990wys4q
	eTjfp5h1AE54BmtsEGCLFoe38bL1luPindza3zBAJX+l5ZY1rV4RhiQUUFc6RxWsoY6rU5F4VkB
	cxs++opqIjntgJ8Nf8pdAvdavgyC4++LhEcRaGjydV7wh4rX0ij30QEza+c+L7Xj2A75RJy04FI
	HeEtBIiF57vG2w3Kkidm7gT1uBhL/3FGeUOIYskcm/m+deeaTQ3pMxPgjQZiSkTejlT38MzgXsr
	MP9VjoMf449RzzQHnF8+pINh/1kQ+ibefmOAeZw/Hi7fdwZV64Es+3GwYQmnWULwf/kIJDoDhz2
	TBuKvMpULNQE6/UY/eiYjIWwwH/ALJI8OeyBrqDzRJDjmiJLa3FjLjHXl0jpo6TL2KW+rTztnWx
	hvXe6mSz/MKx7ZEvIgCTa6/wrThaqDXiyWTLaCfmv5vJAyzCIjnItJcESGM/2yLHpdUDjvmzPoF
	buUl0KiGKyvHbLZROsmsHJFTlYyPYBa9ssvMaO/uw8XlGMwp3OpDWAH6d28Py7pjbSQqkQCmjKC
	mBDW5tbu3xj10v9TlV20RWL7KfChrTQhX0sduB/w/xLWTTbVj5cMkZdxtgrJagKSfNzqwIzeNC2
	cETelXLrWX4JEyUqpC5LzM/sKB3RWQ/7j6MwovvsXVgo2GHwCYsFetlrY=
X-Received: by 2002:a05:6870:2e05:b0:4a7:4324:1814 with SMTP id 586e51a60fabf-4e3d85a14d6mr1014273fac.59.1796377855262;
        Fri, 04 Dec 2026 01:50:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c2005e86sm1010293fac.17.2026.12.04.01.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:50:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:50:31 -0700
Subject: [PATCH v2] serial: 8250: prevent DMA callbacks from restarting a
 closing port
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPz26EIBDGX8VwLiKiZrOnfY/GA+As0FW0MFo3G
 9+9sCa9N5k5fPPnm9+8SITgIJJr8SIBNhfd7JOoPwqirfQGqBuSJnVVd7yqOY2rmhzSvCZHeqn
 big6TpNGuOMw/nm6ctkKoZuiae9MqkoyWAHe3v4989qdOLl+gMTvnCSUjUBWk1zaXEJ8sJfWwY
 25bF3EOzzfkxrPNv3hScCoGoUFchO54czOTdGOp54n0xwkU4HtNz+NJeQJhALgWFnGJV8aMw/I
 BwcNYzsGwZVUs6omNzq87Oxt5hpkA5mEzf5lk8fdHfxy/VS+lgm4BAAA=
X-Change-ID: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_015101_030593_BA1F756F 
X-CRM114-Status: GOOD (  21.07  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock when disabling interrupts.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Apply the same boundary to OMAP, which has its own shutdown and DMA
callbacks but shares the channel-request and release helpers. Check it
in MediaTek's receive callback after taking the port lock as well: its
earlier private shutdown check cannot serialize a callback that has
already passed that check. Reset the state after requesting channels
on the next open. Leave the Broadcom integrated DMA path, which manages
its own shutdown state, unchanged.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_mtk.c  |  3 +++
 drivers/tty/serial/8250/8250_omap.c | 15 ++++++++++++---
 drivers/tty/serial/8250/8250_port.c |  2 ++
 5 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..457732e941af 100644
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
index 1da605cc8601..5f52ed5c14c3 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -19,11 +19,13 @@ static void __dma_tx_complete(void *param)
 	unsigned long	flags;
 	int		ret;
 
+	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -35,6 +37,7 @@ static void __dma_tx_complete(void *param)
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -71,6 +74,8 @@ static void dma_rx_complete(void *param)
 	unsigned long flags;
 
 	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 	if (dma->rx_running)
 		__dma_rx_complete(p);
 
@@ -80,6 +85,7 @@ static void dma_rx_complete(void *param)
 	 */
 	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -94,6 +100,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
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
@@ -308,6 +317,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 4e16cfb05a85..cb0b4598ad07 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -106,6 +106,8 @@ static void mtk8250_dma_rx_complete(void *param)
 		return;
 
 	uart_port_lock_irqsave(&up->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
@@ -131,6 +133,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	mtk8250_rx_dma(up);
 
+out:
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f125332..665f1f692f83 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -780,6 +780,8 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +965,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1023,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1080,11 +1087,13 @@ static void omap_8250_dma_tx_complete(void *param)
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
+	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	guard(uart_port_lock_irqsave)(&p->port);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1123,7 +1132,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..a6b8de8f2e1f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2446,6 +2446,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


