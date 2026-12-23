Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DE7606A334
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 03:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0nIh8hU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8kY5ZNG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=; b=v0nIh8hUuW9tDo
	2UEzUNsPo+PwmOjC7xlhVb0gDbBKsn8fm2Dq1Op994sSs2p/vZAV5eBKi1U/vet9HrPqFXMwXNO34
	HxARHhWsYm55HiP3jY/RiK53EZYPxO50lnRZZTNIWD7aLBmomTv0WV2iR4uUpY6rzAwDZE1kvK1J6
	AxmbZ7DS0o+44+QwcscfWggnskP3CQDGX0n5mvvimiwkdayfereh0dDSp4LKldXv+EOVPHItCeTFl
	YZ5GHnAchbx2a88TeSzUFz6rwIPiPto6lKG9Uy9K7qtT/46BMJg9s7z9hQkj6Z6LX3hG7Ntq5IShX
	is+kaEtrwSdx6b6sUC2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDBZ-0000000C9eI-0gRu;
	Wed, 23 Dec 2026 03:38:41 +0000
Received: from mail-ot1-f50.google.com ([209.85.210.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5f-0000000C6Qh-4792
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:43 +0000
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86652a70a63so895503a34.1
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 19:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996754; x=1798601554; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=C8kY5ZNGaQqOH8vxan6sv19d7L41iUKwzj7KOI2LZNPFWfVXYnE/h9Cng7RaZSXU57
         dTtcQBvfHvHmEP8pt2D93gY7ViqGCpLBMIoLr1hOzSenUREmuCtVg/9FYPUf8pv/R72v
         0XtUkVHkeqH9Wb9Mm83SZAeUviPrG6cuv9cFKPHasfdOM72Quz9A6LcCftYFs6qVJkxO
         Ixv4d7fOncARoRFgQu8GLttmqe2Cs8ihO9qsCceX80c3YHt8tit/l5sxVKyTp0dlbH5i
         CxlLIQe2XpdBmsEwtdzn2F9igjHtdgNhi7y13kWJ3Ph53ndE894rWGDGSv4GSxxN/cZI
         KFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996754; x=1798601554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=MS98Ika9/6uxyeHl+G/EXtX+UBy+PYV+iIPPTfL8YnCSDF5tFWP6ZlCYTHcunLjBo7
         XPxgQTXSnTCZgn22RVnLZ1GyDu/OzWvMsEXrTeUINydKX/goMImzWqTKyG6ypnOULpN4
         8zyQ8uN5duTSUX7j2hPm2UFPGF4KREiISlyapakt+lvn8FuxQuF9h5zLXmQdAKe2gUyS
         +SpFz1hL+anO8MWZIsJyikuqQZ+Gny4T1cK/wKs80Xw4GiIPn2UDV57p81TgwIk+tIeT
         dX2zG1hKLIC5YOh6zTff4JK7HXFDGjobgYCjX0yEo8Pt24Duf0RkxYLCq0JjrCaSU1RX
         2a0g==
X-Forwarded-Encrypted: i=1; AL+hErG4ByjHOwfORzsD8B56DvNFF9JEYBu+xZwUfiVzHotxXvBLroTTbaTewLDlG1rjeszol3WHl/iPN43scsL3Lg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG5pJkghAUw4iAgqFjXVHtbCJuh0Bt6ktW63vPklR1XaMPy2EOM
	vVEgTYqn8mKL7W8JUZzXiUYOrWDto6wkitRpE6ZJKVnqlLnAj/DUheGK
X-Gm-Gg: AZFdTZcqfVdu6EY+2k5YIOYhY0hCQJEuj27TZDEJ6KMWTeaN7kMqVCrWvidb3V1tEj3
	V5c+tmAz+I35Ag6gbErCyN3WggBYfbF+r0Jjfwl/r0Juwc8nBulbUk92S5CpstpoU1T+e924Fq6
	dCw4e3H6H7wDTInnHhl0Uk0jMzA3JBrC/MPqaqhBbFyA0OvySS5xXbnqYkwKd6E/yaejXqcd7QD
	MIiCVHvvW3sbaeFDqOgRQQztZZLQQtrG4awxdy6SCNM8ecGgQvjc/1zkBnzg+hTrhcw3Z09mLkQ
	O217mkIVirh3AnyY6FLWsY9Fr1XKkrYDrymI9L5zYbVs99CYOp/FntBRGMd+qPqr4maVxsvuHiS
	xsqFEGf0Y3zv4BzgeYUgvtQTomvbhiADRZHL6I0Cv8um+TySf2SRbT22Jw6bMl/zxJyI7QRg+jW
	YvpV19kmoP3oRGpg0Kpyv2vzbn7250NlGfJyQP052PaA9+hirVMXvORBfZ/QWzAHQW1hJyXC+LY
	XRmGRUtEyq2d1G9cIBOPqDlsqsGjygSsUVc4yCbELvhWxeMm6CZ76Q7ZbElL3zRh10v+ltRdIhO
	hHaNscknpx8m2BVczFcqQLIP3D4PRU4DcQ18S7nH82OQAxCpW1NfNTIAONZ65s82eewECuUURzJ
	0GlWJX59CdSOMKcmXzwNquxvt16jE0dSMmF+Jna0WN76gzyeToixE81ITfELobAI0LJZ9mVHILK
	SejIi4elM18jydagCCNtYgb2D12LnJc+ny5aiZQz/z6tAWvP7svNhVzpEMS/DhR3zLlfXQWlNBJ
	8al
X-Received: by 2002:a05:6830:a213:10b0:866:70d1:b937 with SMTP id 46e09a7af769-8668407a074mr2424827a34.31.1797996753868;
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:05 -0700
Subject: [PATCH v19 23/26] serial: 8250_mtk: compact retained TX FIFO bytes
 on startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-23-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193237_214647_10266F6F 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk8250_startup() resets xmit_fifo unconditionally so APDMA sees
offset zero as the first TX address. On resume or in-place restart
that silently discards unsent bytes retained in xmit_fifo and races
with concurrent writers if done without port.lock.

Take port.lock in mtk8250_startup() and compact any retained TX bytes
to offset zero in place (using memmove() when contiguous or three
reversals when wrapped) via public kfifo helpers while resetting empty
FIFOs to offset zero.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mtk.c | 39 ++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 83dc1db1b602..3997af4eecfd 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -295,6 +295,12 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 	data->retry_armed = false;
 	data->retry_ms = 0;
 }
+
+static void mtk8250_reverse(u8 *buf, unsigned int start, unsigned int end)
+{
+	for (; start < end; start++, end--)
+		swap(buf[start], buf[end]);
+}
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
@@ -308,10 +314,35 @@ static int mtk8250_startup(struct uart_port *port)
 		up->dma = NULL;
 
 	if (up->dma) {
-		up->dma->rx_ring = false;
-		up->dma->rx_ier_mask = 0;
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		struct tty_port *tport = &port->state->port;
+
+		scoped_guard(uart_port_lock_irqsave, port) {
+			unsigned int count = kfifo_len(&tport->xmit_fifo);
+			unsigned int off = 0;
+			unsigned int linear = count ?
+				kfifo_out_linear(&tport->xmit_fifo, &off, count) : 0;
+
+			up->dma->rx_ring = false;
+			up->dma->rx_ier_mask = 0;
+			data->rx_status = DMA_RX_START;
+			/* APDMA anchors VFF_ADDR at the first TX address; start at offset 0. */
+			if (!count) {
+				kfifo_reset(&tport->xmit_fifo);
+			} else if (off) {
+				unsigned int size = kfifo_size(&tport->xmit_fifo);
+				u8 *buf = tport->xmit_buf;
+
+				if (linear == count) {
+					memmove(buf, buf + off, count);
+				} else {
+					mtk8250_reverse(buf, 0, off - 1);
+					mtk8250_reverse(buf, off, size - 1);
+					mtk8250_reverse(buf, 0, size - 1);
+				}
+				kfifo_reset(&tport->xmit_fifo);
+				kfifo_dma_in_finish(&tport->xmit_fifo, count);
+			}
+		}
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));

-- 
2.53.0


